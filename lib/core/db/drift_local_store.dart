import 'dart:async';
import 'dart:convert';

import 'package:drift/drift.dart';

import '../models/media_summary.dart';
import 'database.dart';
import 'local_store.dart';

/// Persistent [LocalStore] backed by Drift / sqlite3.
///
/// Mirrors [InMemoryLocalStore] semantics (transaction rollback, cursor /
/// has-ever-applied stickiness, cascading folder cleanup) but survives cold
/// starts. The bootstrap controller therefore only needs to seed folders +
/// adopt the cursor when this store has never synced before.
class DriftLocalStore implements LocalStore {
  DriftLocalStore(this._db);

  final AppDatabase _db;

  // ===== Cursor + sticky has-ever-applied =====

  @override
  Future<int> readCursor() async {
    final row = await (_db.select(
      _db.syncState,
    )..where((s) => s.id.equals(0))).getSingleOrNull();
    return row?.cursor ?? 0;
  }

  @override
  Future<void> writeCursor(int cursor) async {
    await _db
        .into(_db.syncState)
        .insertOnConflictUpdate(
          SyncStateCompanion(
            id: const Value(0),
            cursor: Value(cursor),
            // Sticky: any non-zero cursor write proves the device has
            // observed real server state at least once.
            hasEverApplied: cursor > 0
                ? const Value(true)
                : const Value.absent(),
          ),
        );
  }

  // ===== Media =====

  @override
  Future<void> upsertMedia(MediaSummary media) async {
    await _db.into(_db.media).insertOnConflictUpdate(_mediaCompanion(media));
  }

  @override
  Future<void> markMediaTrashed(String mediaId, bool trashed) async {
    if (trashed) {
      await _db
          .into(_db.trashedMedia)
          .insertOnConflictUpdate(
            TrashedMediaCompanion.insert(mediaId: mediaId),
          );
    } else {
      await (_db.delete(
        _db.trashedMedia,
      )..where((t) => t.mediaId.equals(mediaId))).go();
    }
  }

  @override
  Future<void> deleteMedia(List<String> mediaIds) async {
    if (mediaIds.isEmpty) return;
    await _db.transaction(() async {
      // The deletes cover every dependent table that references mediaId.
      // We deliberately don't rely on FK cascades because not every link
      // (folder_membership, media_tags) declares a FK — those tables hold
      // ids without corresponding media rows during sync transients.
      await (_db.delete(
        _db.trashedMedia,
      )..where((t) => t.mediaId.isIn(mediaIds))).go();
      await (_db.delete(
        _db.mediaTags,
      )..where((t) => t.mediaId.isIn(mediaIds))).go();
      await (_db.delete(
        _db.folderMembership,
      )..where((t) => t.mediaId.isIn(mediaIds))).go();
      await (_db.delete(_db.media)..where((t) => t.id.isIn(mediaIds))).go();
    });
  }

  @override
  Future<void> setMediaTags(String mediaId, List<String> tags) async {
    await _db.transaction(() async {
      await (_db.delete(
        _db.mediaTags,
      )..where((t) => t.mediaId.equals(mediaId))).go();
      for (final tag in tags) {
        await _db
            .into(_db.mediaTags)
            .insertOnConflictUpdate(
              MediaTagsCompanion.insert(mediaId: mediaId, tag: tag),
            );
      }
    });
  }

  @override
  Future<void> renameMedia(String mediaId, String originalFilename) async {
    await (_db.update(_db.media)..where((t) => t.id.equals(mediaId))).write(
      MediaCompanion(originalFilename: Value(originalFilename)),
    );
  }

  // ===== Folders =====

  @override
  Future<void> upsertFolder(String id, Map<String, dynamic> payload) async {
    await _db
        .into(_db.folders)
        .insertOnConflictUpdate(
          FoldersCompanion.insert(id: id, payloadJson: jsonEncode(payload)),
        );
  }

  @override
  Future<void> deleteFolder(String id) async {
    await _db.transaction(() async {
      await (_db.delete(
        _db.folderMembership,
      )..where((t) => t.folderId.equals(id))).go();
      await (_db.delete(_db.folders)..where((t) => t.id.equals(id))).go();
    });
  }

  @override
  Future<void> updateFolderSortOrder(String id, int sortOrder) async {
    final row = await (_db.select(
      _db.folders,
    )..where((f) => f.id.equals(id))).getSingleOrNull();
    if (row == null) return;
    final payload = (jsonDecode(row.payloadJson) as Map)
        .cast<String, dynamic>();
    payload['sort_order'] = sortOrder;
    await _db
        .into(_db.folders)
        .insertOnConflictUpdate(
          FoldersCompanion.insert(id: id, payloadJson: jsonEncode(payload)),
        );
  }

  @override
  Future<void> addFolderMembership(
    String folderId,
    List<String> mediaIds,
  ) async {
    if (mediaIds.isEmpty) return;
    await _db.transaction(() async {
      for (final mediaId in mediaIds) {
        await _db
            .into(_db.folderMembership)
            .insertOnConflictUpdate(
              FolderMembershipCompanion.insert(
                folderId: folderId,
                mediaId: mediaId,
              ),
            );
      }
    });
  }

  @override
  Future<void> removeFolderMembership(
    String folderId,
    List<String> mediaIds,
  ) async {
    if (mediaIds.isEmpty) return;
    await (_db.delete(
          _db.folderMembership,
        )..where((t) => t.folderId.equals(folderId) & t.mediaId.isIn(mediaIds)))
        .go();
  }

  // ===== People + face assignments =====

  @override
  Future<void> upsertPerson(String id, Map<String, dynamic> payload) async {
    await _db
        .into(_db.people)
        .insertOnConflictUpdate(
          PeopleCompanion.insert(id: id, payloadJson: jsonEncode(payload)),
        );
  }

  @override
  Future<void> deletePerson(String id) async {
    await _db.transaction(() async {
      await (_db.delete(
        _db.faceAssignments,
      )..where((t) => t.personId.equals(id))).go();
      await (_db.delete(_db.people)..where((t) => t.id.equals(id))).go();
    });
  }

  @override
  Future<void> mergePeople({
    required String sourceId,
    required String targetId,
  }) async {
    await _db.transaction(() async {
      // Remap face assignments first, then drop the source.
      await _db.customStatement(
        'UPDATE face_assignments SET person_id = ? WHERE person_id = ?',
        [targetId, sourceId],
      );
      await (_db.delete(_db.people)..where((t) => t.id.equals(sourceId))).go();
    });
  }

  @override
  Future<void> assignFace({
    required String faceId,
    required String personId,
  }) async {
    await _db
        .into(_db.faceAssignments)
        .insertOnConflictUpdate(
          FaceAssignmentsCompanion.insert(faceId: faceId, personId: personId),
        );
  }

  @override
  Future<void> unassignFace(String faceId) async {
    await (_db.delete(
      _db.faceAssignments,
    )..where((t) => t.faceId.equals(faceId))).go();
  }

  // ===== Library purge =====

  @override
  Future<void> purgeLibrary() async {
    await _db.transaction(() async {
      await _db.delete(_db.media).go();
      await _db.delete(_db.trashedMedia).go();
      await _db.delete(_db.mediaTags).go();
      await _db.delete(_db.folders).go();
      await _db.delete(_db.folderMembership).go();
      await _db.delete(_db.people).go();
      await _db.delete(_db.faceAssignments).go();
      // Reset sync_state to a fresh-install shape. Logout drops the sticky
      // bit; library.purged + the bootstrap full-resync flow rely on it too.
      await _db
          .into(_db.syncState)
          .insertOnConflictUpdate(
            const SyncStateCompanion(
              id: Value(0),
              cursor: Value(0),
              hasEverApplied: Value(false),
            ),
          );
    });
  }

  // ===== Transaction wrapper =====

  @override
  Future<T> applyInTransaction<T>(Future<T> Function() body) {
    // Drift's `transaction` rolls back on throw, matching the contract that
    // delta_replay relies on for cursor advance + event apply atomicity.
    return _db.transaction(body);
  }

  // ===== Read accessors =====

  @override
  Future<bool> hasCachedMedia() async {
    final row = await (_db.select(
      _db.syncState,
    )..where((s) => s.id.equals(0))).getSingleOrNull();
    if (row == null) return false;
    if (row.hasEverApplied) return true;
    // Fall back to the actual table — useful for the in-memory test fixture
    // where the migration onCreate seed row may not run.
    final count =
        await (_db.selectOnly(_db.media)..addColumns([_db.media.id.count()]))
            .map((r) => r.read(_db.media.id.count()) ?? 0)
            .getSingle();
    return count > 0;
  }

  @override
  Future<List<MediaSummary>> allMedia() async {
    final query = _db.select(_db.media).join([
      leftOuterJoin(
        _db.trashedMedia,
        _db.trashedMedia.mediaId.equalsExp(_db.media.id),
      ),
    ])..where(_db.trashedMedia.mediaId.isNull());
    final rows = await query.get();
    return rows.map((row) => _mediaFromRow(row.readTable(_db.media))).toList();
  }

  @override
  Future<bool> isMediaTrashed(String mediaId) async {
    final row = await (_db.select(
      _db.trashedMedia,
    )..where((t) => t.mediaId.equals(mediaId))).getSingleOrNull();
    return row != null;
  }

  @override
  Future<Set<String>> trashedMediaIds() async {
    final rows = await _db.select(_db.trashedMedia).get();
    return {for (final row in rows) row.mediaId};
  }

  @override
  Future<List<String>> mediaInFolder(String folderId) async {
    final rows = await (_db.select(
      _db.folderMembership,
    )..where((t) => t.folderId.equals(folderId))).get();
    return rows.map((r) => r.mediaId).toList();
  }

  @override
  Future<List<String>> mediaTags(String mediaId) async {
    final rows = await (_db.select(
      _db.mediaTags,
    )..where((t) => t.mediaId.equals(mediaId))).get();
    return rows.map((r) => r.tag).toList();
  }

  // ===== Helpers =====

  MediaCompanion _mediaCompanion(MediaSummary media) {
    return MediaCompanion(
      id: Value(media.id),
      filename: Value(media.filename),
      originalFilename: Value(media.originalFilename),
      mediaType: Value(media.mediaType),
      uploadedAt: Value(media.uploadedAt),
      originalDate: Value(media.originalDate),
      sizeBytes: Value(media.sizeBytes),
      isFavorite: Value(media.isFavorite),
      width: Value(media.width),
      height: Value(media.height),
    );
  }

  MediaSummary _mediaFromRow(MediaData row) {
    return MediaSummary(
      id: row.id,
      filename: row.filename,
      originalFilename: row.originalFilename,
      mediaType: row.mediaType,
      uploadedAt: row.uploadedAt,
      originalDate: row.originalDate,
      sizeBytes: row.sizeBytes,
      isFavorite: row.isFavorite,
      width: row.width,
      height: row.height,
    );
  }
}
