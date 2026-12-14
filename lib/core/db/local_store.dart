import '../models/media_summary.dart';

/// Local persistence boundary used by the delta-replay engine.
///
/// Implementations must support snapshot/restore so [applyInTransaction] can
/// roll back on error — the apply loop's atomicity guarantees (cursor advances
/// iff all events in a page applied cleanly) depend on this.
abstract class LocalStore {
  Future<int> readCursor();
  Future<void> writeCursor(int cursor);

  Future<void> upsertMedia(MediaSummary media);
  Future<void> markMediaTrashed(String mediaId, bool trashed);
  Future<void> deleteMedia(List<String> mediaIds);
  Future<void> setMediaTags(String mediaId, List<String> tags);

  /// Adopt the server's name for a media item (`media.moved`). A no-op for
  /// an item this store does not hold.
  Future<void> renameMedia(String mediaId, String originalFilename);

  Future<void> upsertFolder(String id, Map<String, dynamic> payload);
  Future<void> deleteFolder(String id);
  Future<void> updateFolderSortOrder(String id, int sortOrder);

  Future<void> addFolderMembership(String folderId, List<String> mediaIds);
  Future<void> removeFolderMembership(String folderId, List<String> mediaIds);

  // People + face assignments. The mobile UI doesn't render people yet, but
  // the local store keeps the data so when the people view ships the cache
  // is already populated by ongoing sync.
  Future<void> upsertPerson(String id, Map<String, dynamic> payload);
  Future<void> deletePerson(String id);

  /// Merge [sourceId] **into** [targetId]; the source person ceases to exist.
  ///
  /// Named, like [assignFace], because both ids are bare strings: a swap would
  /// compile and merge the wrong way round. It also keeps this contract aligned
  /// with `ApiClient.mergePeople`, which used to take the pair in a different
  /// order than the store did.
  Future<void> mergePeople({
    required String sourceId,
    required String targetId,
  });
  Future<void> assignFace({required String faceId, required String personId});
  Future<void> unassignFace(String faceId);

  Future<void> purgeLibrary();

  Future<T> applyInTransaction<T>(Future<T> Function() body);

  Future<bool> hasCachedMedia();
  Future<List<MediaSummary>> allMedia();
  Future<bool> isMediaTrashed(String mediaId);
  Future<Set<String>> trashedMediaIds();
  Future<List<String>> mediaInFolder(String folderId);
  Future<List<String>> mediaTags(String mediaId);
}
