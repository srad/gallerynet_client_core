import '../models/media_summary.dart';
import 'local_store.dart';

/// In-memory [LocalStore] with snapshot/restore semantics.
///
/// Used by tests and as the initial production cache until a persistent
/// backend lands. All mutations performed inside [applyInTransaction] are
/// rolled back together if the body throws.
class InMemoryLocalStore implements LocalStore {
  int _cursor = 0;
  bool _hasEverApplied = false;
  final Map<String, MediaSummary> _media = {};
  final Set<String> _trashed = {};
  final Map<String, List<String>> _tags = {};
  final Map<String, Map<String, dynamic>> _folders = {};
  final Map<String, Set<String>> _folderMembership = {};
  final Map<String, Map<String, dynamic>> _people = {};
  // face_id -> person_id. Unassigned faces are absent.
  final Map<String, String> _faceAssignments = {};

  @override
  Future<int> readCursor() async => _cursor;

  @override
  Future<void> writeCursor(int cursor) async {
    _cursor = cursor;
    // Sticky: once the store has observed a real server state (cursor > 0),
    // that fact outlives subsequent events that empty the library (a purge,
    // or deleting every media). Callers use [hasCachedMedia] to decide
    // whether a local-empty answer is authoritative vs. "not synced yet".
    if (cursor > 0) {
      _hasEverApplied = true;
    }
  }

  @override
  Future<void> upsertMedia(MediaSummary media) async {
    _media[media.id] = media;
  }

  @override
  Future<void> markMediaTrashed(String mediaId, bool trashed) async {
    if (trashed) {
      _trashed.add(mediaId);
    } else {
      _trashed.remove(mediaId);
    }
  }

  @override
  Future<void> deleteMedia(List<String> mediaIds) async {
    for (final id in mediaIds) {
      _media.remove(id);
      _trashed.remove(id);
      _tags.remove(id);
      for (final members in _folderMembership.values) {
        members.remove(id);
      }
    }
  }

  @override
  Future<void> setMediaTags(String mediaId, List<String> tags) async {
    _tags[mediaId] = List.of(tags);
  }

  @override
  Future<void> renameMedia(String mediaId, String originalFilename) async {
    final existing = _media[mediaId];
    if (existing == null) return;
    _media[mediaId] = existing.copyWith(originalFilename: originalFilename);
  }

  @override
  Future<void> upsertFolder(String id, Map<String, dynamic> payload) async {
    _folders[id] = Map.of(payload);
  }

  @override
  Future<void> deleteFolder(String id) async {
    _folders.remove(id);
    _folderMembership.remove(id);
  }

  @override
  Future<void> updateFolderSortOrder(String id, int sortOrder) async {
    final existing = _folders[id];
    if (existing == null) return;
    existing['sort_order'] = sortOrder;
  }

  @override
  Future<void> addFolderMembership(
    String folderId,
    List<String> mediaIds,
  ) async {
    (_folderMembership[folderId] ??= <String>{}).addAll(mediaIds);
  }

  @override
  Future<void> removeFolderMembership(
    String folderId,
    List<String> mediaIds,
  ) async {
    _folderMembership[folderId]?.removeAll(mediaIds);
  }

  @override
  Future<void> upsertPerson(String id, Map<String, dynamic> payload) async {
    _people[id] = Map.of(payload);
  }

  @override
  Future<void> deletePerson(String id) async {
    _people.remove(id);
    // Unassign any faces that were attached to this person.
    _faceAssignments.removeWhere((_, personId) => personId == id);
  }

  @override
  Future<void> mergePeople({
    required String sourceId,
    required String targetId,
  }) async {
    _people.remove(sourceId);
    _faceAssignments.updateAll(
      (_, personId) => personId == sourceId ? targetId : personId,
    );
  }

  @override
  Future<void> assignFace({
    required String faceId,
    required String personId,
  }) async {
    _faceAssignments[faceId] = personId;
  }

  @override
  Future<void> unassignFace(String faceId) async {
    _faceAssignments.remove(faceId);
  }

  @override
  Future<void> purgeLibrary() async {
    _media.clear();
    _trashed.clear();
    _tags.clear();
    _folders.clear();
    _folderMembership.clear();
    _people.clear();
    _faceAssignments.clear();
    // purge is also the logout path (via AuthRepository) — the device is no
    // longer associated with any server state, so we drop the sticky bit too.
    _hasEverApplied = false;
  }

  @override
  Future<T> applyInTransaction<T>(Future<T> Function() body) async {
    final snapshot = _Snapshot(this);
    try {
      return await body();
    } catch (_) {
      snapshot.restore(this);
      rethrow;
    }
  }

  @override
  Future<bool> hasCachedMedia() async => _hasEverApplied || _media.isNotEmpty;

  @override
  Future<List<MediaSummary>> allMedia() async {
    return _media.values
        .where((m) => !_trashed.contains(m.id))
        .toList(growable: false);
  }

  @override
  Future<List<String>> mediaInFolder(String folderId) async {
    return (_folderMembership[folderId] ?? const <String>{}).toList();
  }

  @override
  Future<List<String>> mediaTags(String mediaId) async {
    return List.of(_tags[mediaId] ?? const []);
  }

  @override
  Future<bool> isMediaTrashed(String mediaId) async =>
      _trashed.contains(mediaId);

  @override
  Future<Set<String>> trashedMediaIds() async => Set<String>.of(_trashed);

  bool isTrashed(String mediaId) => _trashed.contains(mediaId);
  Map<String, dynamic>? folder(String id) => _folders[id];
  bool folderExists(String id) => _folders.containsKey(id);
  Map<String, dynamic>? person(String id) => _people[id];
  String? faceAssignment(String faceId) => _faceAssignments[faceId];
}

class _Snapshot {
  _Snapshot(InMemoryLocalStore store)
    : _cursor = store._cursor,
      _hasEverApplied = store._hasEverApplied,
      _media = Map.of(store._media),
      _trashed = Set.of(store._trashed),
      _tags = {for (final e in store._tags.entries) e.key: List.of(e.value)},
      _folders = {
        for (final e in store._folders.entries) e.key: Map.of(e.value),
      },
      _folderMembership = {
        for (final e in store._folderMembership.entries) e.key: Set.of(e.value),
      },
      _people = {for (final e in store._people.entries) e.key: Map.of(e.value)},
      _faceAssignments = Map.of(store._faceAssignments);

  final int _cursor;
  final bool _hasEverApplied;
  final Map<String, MediaSummary> _media;
  final Set<String> _trashed;
  final Map<String, List<String>> _tags;
  final Map<String, Map<String, dynamic>> _folders;
  final Map<String, Set<String>> _folderMembership;
  final Map<String, Map<String, dynamic>> _people;
  final Map<String, String> _faceAssignments;

  void restore(InMemoryLocalStore store) {
    store._cursor = _cursor;
    store._hasEverApplied = _hasEverApplied;
    store._media
      ..clear()
      ..addAll(_media);
    store._trashed
      ..clear()
      ..addAll(_trashed);
    store._tags
      ..clear()
      ..addAll(_tags);
    store._folders
      ..clear()
      ..addAll(_folders);
    store._folderMembership
      ..clear()
      ..addAll(_folderMembership);
    store._people
      ..clear()
      ..addAll(_people);
    store._faceAssignments
      ..clear()
      ..addAll(_faceAssignments);
  }
}
