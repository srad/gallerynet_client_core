import 'dart:async';

/// Directories the app hides inside the sync folder: files it moved out of the
/// user's way, not content to upload.
const syncFolderTrashDirectory = '.gallerynet-trash';
const syncFolderConflictsDirectory = '.gallerynet-conflicts';

/// Whether [relativePath] sits inside one of those directories.
///
/// Every [SyncFolderSource.listEntries] implementation is expected to exclude
/// them, but an entry that slips through looks like brand-new content and gets
/// uploaded again — which is how trashed media came back as duplicates.
bool isInternalHiddenSyncPath(String relativePath) {
  return relativePath
      .split(RegExp(r'[\\/]'))
      .any(
        (part) =>
            part == syncFolderTrashDirectory ||
            part == syncFolderConflictsDirectory,
      );
}

class SyncFolderEntry {
  const SyncFolderEntry({
    required this.sourceId,
    required this.relativePath,
    required this.modifiedAt,
    required this.sizeBytes,
  });

  final String sourceId;
  final String relativePath;
  final DateTime modifiedAt;
  final int sizeBytes;

  factory SyncFolderEntry.fromJson(Map<Object?, Object?> json) {
    return SyncFolderEntry(
      sourceId: json['source_id'] as String? ?? '',
      relativePath: json['relative_path'] as String? ?? '',
      modifiedAt: DateTime.fromMillisecondsSinceEpoch(
        (json['modified_at_ms'] as num?)?.toInt() ?? 0,
      ),
      sizeBytes: (json['size_bytes'] as num?)?.toInt() ?? 0,
    );
  }
}

enum SyncFolderReadAccessStatus { granted, denied, limited, permanentlyDenied }

class SyncFolderReadAccess {
  const SyncFolderReadAccess({
    required this.status,
    this.missingPermissions = const [],
  });

  static const granted = SyncFolderReadAccess(
    status: SyncFolderReadAccessStatus.granted,
  );

  final SyncFolderReadAccessStatus status;
  final List<String> missingPermissions;

  bool get isGranted => status == SyncFolderReadAccessStatus.granted;

  String get userMessage {
    return switch (status) {
      SyncFolderReadAccessStatus.granted => '',
      SyncFolderReadAccessStatus.limited =>
        'Allow full photo and video access to scan the GalleryNet Sync folder.',
      SyncFolderReadAccessStatus.permanentlyDenied =>
        'Allow photo and video access for GalleryNet in Android Settings to scan the sync folder.',
      SyncFolderReadAccessStatus.denied =>
        'Allow photo and video access to scan the GalleryNet Sync folder.',
    };
  }
}

abstract class SyncFolderSource {
  int get storageBackendVersion => 0;

  Future<String> displayPath();

  Future<bool> isConfigured() async => true;

  Future<bool> chooseFolder() async => false;

  Future<SyncFolderReadAccess> ensureReadAccess({bool prompt = true}) async {
    return SyncFolderReadAccess.granted;
  }

  Future<List<SyncFolderEntry>> listEntries();

  Future<List<SyncFolderEntry>> importFiles(List<String> sourcePaths);

  Future<Stream<void>> watch();

  Future<String> prepareUpload(SyncFolderEntry entry);

  Future<void> releasePreparedUpload(String preparedPath) async {}

  /// Move a visible sync-folder file into the hidden local trash. Returning
  /// null means the caller should keep a tombstone because the unchanged file
  /// may still be visible and must not be uploaded again.
  Future<String?> moveToHiddenTrash(
    SyncFolderEntry entry, {
    required String reason,
  }) async => null;

  /// Restore a hidden local-trash file to its original visible path. The
  /// returned entry reflects the restored visible file metadata.
  Future<SyncFolderEntry?> restoreFromHiddenTrash({
    required String trashRelativePath,
    required String targetRelativePath,
  }) async => null;

  Future<bool> removeHiddenTrash(
    String trashRelativePath, {
    required String reason,
  }) async => false;

  /// Remove a local sync-folder source after the server permanently deletes
  /// the corresponding media. Implementations should move to a backend-local
  /// conflict/quarantine area when direct deletion is not appropriate.
  /// Returning false means the caller must keep a tombstone so the unchanged
  /// file is not uploaded again.
  Future<bool> removeOrQuarantine(
    SyncFolderEntry entry, {
    required String reason,
  }) async => false;

  Future<bool> migrateLegacyFolder() async => false;

  Future<void> rescanFolder() async {}
}
