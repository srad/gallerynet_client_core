import 'dart:io';
import 'dart:isolate';

import 'package:crypto/crypto.dart';
import 'package:dio/dio.dart';
import 'package:path/path.dart' as p;

import '../../../core/constants/supported_media_types.dart';
import '../../../core/diagnostics/app_log.dart';
import '../../../core/models/offline_item.dart';
import '../../../core/network/api_client.dart';
import '../../../core/storage/preferences_service.dart';
import '../../auth/domain/app_session.dart';
import '../domain/backup_record.dart';
import '../domain/backup_run_result.dart';
import '../domain/backup_settings.dart';
import 'sync_folder_source.dart';

/// Lowercase-hex SHA-256 of a file - the server's identity for its bytes.
/// Streamed on a separate isolate, so a multi-GB video neither loads whole nor
/// stalls the UI.
Future<String> sha256OfFile(String path) => Isolate.run(
  () async => (await sha256.bind(File(path).openRead()).first).toString(),
);

class BackupUploadCallbacks {
  const BackupUploadCallbacks({
    this.onPendingEntries,
    this.onItemStarted,
    this.onItemProgress,
    this.onItemCompleted,
  });

  final void Function(List<SyncFolderEntry> entries)? onPendingEntries;
  final void Function(SyncFolderEntry entry)? onItemStarted;
  final void Function(SyncFolderEntry entry, int sentBytes, int totalBytes)?
  onItemProgress;
  final void Function(SyncFolderEntry entry, UploadResult result)?
  onItemCompleted;
}

class BackupRepository {
  BackupRepository({
    required ApiClient apiClient,
    required PreferencesService preferencesService,
    required SyncFolderSource syncFolderSource,
    Future<void> Function(Duration duration) delay = _defaultDelay,
    Future<String> Function(String path) contentHasher = sha256OfFile,
  }) : _apiClient = apiClient,
       _preferencesService = preferencesService,
       _syncFolderSource = syncFolderSource,
       _delay = delay,
       _contentHasher = contentHasher;

  static const int _checkpointEvery = 10;
  static const int _uploadAttempts = 3;

  static Future<void> _defaultDelay(Duration duration) =>
      Future<void>.delayed(duration);

  final ApiClient _apiClient;
  final PreferencesService _preferencesService;
  final SyncFolderSource _syncFolderSource;
  final Future<void> Function(Duration duration) _delay;
  final Future<String> Function(String path) _contentHasher;

  Future<BackupSettings> initializeStorage() {
    return _initializeStorage();
  }

  Future<BackupSettings> readSettings() {
    return _preferencesService.readBackupSettings();
  }

  Future<BackupSettings> setEnabled(bool value) async {
    final current = await readSettings();
    final next = current.copyWith(enabled: value);
    await _preferencesService.writeBackupSettings(next);
    return next;
  }

  Future<String> syncFolderPath() async {
    return _syncFolderSource.displayPath();
  }

  Future<bool> isSyncFolderConfigured() {
    return _syncFolderSource.isConfigured();
  }

  Future<SyncFolderReadAccess> ensureSyncFolderAccess({bool prompt = true}) {
    return _syncFolderSource.ensureReadAccess(prompt: prompt);
  }

  Future<bool> chooseSyncFolder() async {
    final selected = await _syncFolderSource.chooseFolder();
    if (selected) {
      await initializeStorage();
    }
    return selected;
  }

  Future<List<SyncFolderEntry>> importFiles(List<String> sourcePaths) async {
    final access = await _syncFolderSource.ensureReadAccess();
    if (!access.isGranted) {
      throw Exception(access.userMessage);
    }
    return _syncFolderSource.importFiles(sourcePaths);
  }

  /// Copies files the user already uploaded into the sync folder and records
  /// each one with its server media id, so later server trash, restore and
  /// delete events find the copy.
  ///
  /// Files are imported one at a time because a source skips a missing file
  /// without saying so: importing them in one batch and pairing the result
  /// with the ids by position would give a file another file's id.
  Future<List<SyncFolderEntry>> importUploadedFiles({
    required Map<String, String> mediaIdBySourcePath,
  }) async {
    if (mediaIdBySourcePath.isEmpty) {
      return const [];
    }
    final access = await _syncFolderSource.ensureReadAccess();
    if (!access.isGranted) {
      throw Exception(access.userMessage);
    }
    final recordsByRelativePath = {
      for (final record in await _preferencesService.readSyncFolderRecords())
        record.relativePath: record,
    };
    final now = DateTime.now();
    final imported = <SyncFolderEntry>[];
    for (final MapEntry(key: sourcePath, value: mediaId)
        in mediaIdBySourcePath.entries) {
      for (final entry in await _syncFolderSource.importFiles([sourcePath])) {
        imported.add(entry);
        recordsByRelativePath[entry.relativePath] = BackupRecord(
          relativePath: entry.relativePath,
          modifiedAt: entry.modifiedAt,
          sizeBytes: entry.sizeBytes,
          uploadedAt: now,
          mediaId: mediaId,
        );
      }
    }
    if (imported.isNotEmpty) {
      await _preferencesService.writeSyncFolderRecords(
        recordsByRelativePath.values.toList(growable: false),
      );
    }
    return imported;
  }

  Future<void> moveMediaToTrash(List<String> mediaIds) async {
    if (mediaIds.isEmpty) {
      return;
    }
    final targetIds = mediaIds.toSet();
    final recordsByRelativePath = {
      for (final record in await _preferencesService.readSyncFolderRecords())
        record.relativePath: record,
    };
    final entriesByRelativePath = {
      for (final entry in await _syncFolderSource.listEntries())
        entry.relativePath: entry,
    };
    final now = DateTime.now();
    var changed = false;
    var matched = 0;
    var moved = 0;
    var tombstoned = 0;

    for (final record in recordsByRelativePath.values.toList()) {
      if (record.mediaId == null ||
          !targetIds.contains(record.mediaId) ||
          record.trashedAt != null) {
        continue;
      }
      matched++;
      final entry = entriesByRelativePath[record.relativePath];
      if (entry == null) {
        AppLog.d(
          LogChannel.backup,
          'trash: ${record.relativePath} already gone from the folder',
        );
        recordsByRelativePath[record.relativePath] = record.copyWith(
          trashedAt: now,
          tombstonedAt: now,
        );
        changed = true;
        continue;
      }
      if (!_sameFile(entry, record)) {
        AppLog.d(
          LogChannel.backup,
          'trash: ${record.relativePath} changed since upload; tombstoning only',
        );
        tombstoned++;
        recordsByRelativePath[record.relativePath] = record.copyWith(
          tombstonedAt: now,
        );
        changed = true;
        continue;
      }
      final updated = await _moveRecordToHiddenTrash(
        record: record,
        entry: entry,
        now: now,
        reason: 'trash',
      );
      if (updated.trashedAt == null) {
        tombstoned++;
      } else {
        moved++;
      }
      recordsByRelativePath[record.relativePath] = updated;
      changed = true;
    }

    if (changed) {
      await _preferencesService.writeSyncFolderRecords(
        recordsByRelativePath.values.toList(growable: false),
      );
    }
    // The counts are the diagnosis: "matched 0 of 3" means the trashed media
    // were never uploaded from this device (or were re-uploaded under new ids),
    // which is a different problem from a file that could not be moved.
    AppLog.i(
      LogChannel.backup,
      'moveMediaToTrash: ${mediaIds.length} id(s) in, '
      '$matched matched a record, $moved file(s) moved to hidden trash, '
      '$tombstoned tombstoned',
    );
  }

  /// Moves [entry] into the hidden trash and returns [record] marked trashed.
  /// If the file cannot be moved, the record is tombstoned instead so the file
  /// is not re-uploaded on every run.
  Future<BackupRecord> _moveRecordToHiddenTrash({
    required BackupRecord record,
    required SyncFolderEntry entry,
    required DateTime now,
    required String reason,
  }) async {
    final trashRelativePath = await _syncFolderSource.moveToHiddenTrash(
      entry,
      reason: reason,
    );
    if (trashRelativePath == null) {
      AppLog.w(
        LogChannel.backup,
        '$reason: could not move ${record.relativePath} to hidden trash; '
        'tombstoning so it is not re-uploaded',
      );
      return record.copyWith(tombstonedAt: now);
    }
    return record.copyWith(
      trashedAt: now,
      trashRelativePath: trashRelativePath,
      clearTombstone: true,
    );
  }

  Future<void> restoreMediaFromTrash(List<String> mediaIds) async {
    if (mediaIds.isEmpty) {
      return;
    }
    final targetIds = mediaIds.toSet();
    final recordsByRelativePath = {
      for (final record in await _preferencesService.readSyncFolderRecords())
        record.relativePath: record,
    };
    var changed = false;
    // Listed only when needed: a SAF folder listing is slow.
    Map<String, SyncFolderEntry>? entriesByRelativePath;

    for (final record in recordsByRelativePath.values.toList()) {
      if (record.mediaId == null || !targetIds.contains(record.mediaId)) {
        continue;
      }
      if (record.trashedAt == null) {
        // The file stayed in place because moving it to the hidden trash
        // failed, and the record was tombstoned instead. The server restore
        // makes it active again, as long as it is still the uploaded file.
        if (record.tombstonedAt == null) {
          continue;
        }
        entriesByRelativePath ??= {
          for (final entry in await _syncFolderSource.listEntries())
            entry.relativePath: entry,
        };
        final entry = entriesByRelativePath[record.relativePath];
        if (entry != null && _sameFile(entry, record)) {
          recordsByRelativePath[record.relativePath] = record.copyWith(
            clearTombstone: true,
          );
          changed = true;
        }
        continue;
      }
      final trashRelativePath = record.trashRelativePath;
      if (trashRelativePath == null || trashRelativePath.isEmpty) {
        recordsByRelativePath[record.relativePath] = record.copyWith(
          clearTrash: true,
        );
        changed = true;
        continue;
      }
      final restored = await _syncFolderSource.restoreFromHiddenTrash(
        trashRelativePath: trashRelativePath,
        targetRelativePath: record.relativePath,
      );
      if (restored == null) {
        continue;
      }
      final restoredRecord = record.copyWith(
        relativePath: restored.relativePath,
        modifiedAt: restored.modifiedAt,
        sizeBytes: restored.sizeBytes,
        clearTrash: true,
        clearTombstone: true,
      );
      recordsByRelativePath.remove(record.relativePath);
      recordsByRelativePath[restored.relativePath] = restoredRecord;
      changed = true;
    }

    if (changed) {
      await _preferencesService.writeSyncFolderRecords(
        recordsByRelativePath.values.toList(growable: false),
      );
    }
  }

  Future<void> reconcileDisposedMedia(List<String> mediaIds) async {
    if (mediaIds.isEmpty) {
      return;
    }
    final disposedIds = mediaIds.toSet();
    final recordsByRelativePath = {
      for (final record in await _preferencesService.readSyncFolderRecords())
        record.relativePath: record,
    };
    final entriesByRelativePath = {
      for (final entry in await _syncFolderSource.listEntries())
        entry.relativePath: entry,
    };
    var changed = false;
    final now = DateTime.now();

    for (final record in recordsByRelativePath.values.toList()) {
      if (record.mediaId == null || !disposedIds.contains(record.mediaId)) {
        continue;
      }
      if (record.trashedAt != null && record.trashRelativePath != null) {
        final removed = await _syncFolderSource.removeHiddenTrash(
          record.trashRelativePath!,
          reason: 'permanent-delete',
        );
        if (removed) {
          recordsByRelativePath.remove(record.relativePath);
        } else {
          recordsByRelativePath[record.relativePath] = record.copyWith(
            tombstonedAt: now,
          );
        }
        changed = true;
        continue;
      }
      final entry = entriesByRelativePath[record.relativePath];
      if (entry == null) {
        recordsByRelativePath.remove(record.relativePath);
        changed = true;
        continue;
      }
      if (!_sameFile(entry, record)) {
        recordsByRelativePath[record.relativePath] = record.copyWith(
          tombstonedAt: now,
        );
        changed = true;
        continue;
      }
      final removed = await _syncFolderSource.removeOrQuarantine(
        entry,
        reason: 'remote-delete',
      );
      if (removed) {
        recordsByRelativePath.remove(record.relativePath);
      } else {
        recordsByRelativePath[record.relativePath] = record.copyWith(
          tombstonedAt: now,
        );
      }
      changed = true;
    }

    if (changed) {
      await _preferencesService.writeSyncFolderRecords(
        recordsByRelativePath.values.toList(growable: false),
      );
    }
  }

  /// Returns [OfflineItem]s synthesized from GalleryNet Sync folder records
  /// that have been confirmed on the server (have a [BackupRecord.mediaId])
  /// and still exist on disk.  These are not persisted — derived fresh each call.
  Future<List<OfflineItem>> listLocalOfflineItems() async {
    if (!await _syncFolderSource.isConfigured()) {
      return const [];
    }
    final records = await _preferencesService.readSyncFolderRecords();
    List<SyncFolderEntry> entries;
    try {
      entries = await _syncFolderSource.listEntries();
    } catch (_) {
      return const [];
    }
    final entryByRelativePath = {
      for (final entry in entries) entry.relativePath: entry,
    };
    const videoExtensions = {'.mp4', '.mov', '.avi', '.mkv', '.webm'};
    final result = <OfflineItem>[];
    for (final record in records) {
      if (record.mediaId == null) continue;
      if (record.trashedAt != null) continue;
      if (record.tombstonedAt != null) continue;
      final entry = entryByRelativePath[record.relativePath];
      if (entry == null) continue;
      final ext = p.extension(record.relativePath).toLowerCase();
      final mediaType = videoExtensions.contains(ext) ? 'video' : 'image';
      result.add(
        OfflineItem(
          mediaId: record.mediaId!,
          originalFilename: p.basename(record.relativePath),
          mediaType: mediaType,
          localPath: entry.sourceId,
          downloadedAt: record.uploadedAt,
          sizeBytes: record.sizeBytes,
          isFromSyncFolder: true,
        ),
      );
    }
    return result;
  }

  Future<Stream<void>> watchSyncFolder() {
    return _syncFolderSource.watch();
  }

  Future<BackupRunResult> backupNewAssets(
    AppSession session, {
    bool requestReadAccess = true,
    BackupUploadCallbacks? uploadCallbacks,
    CancelToken? cancelToken,
  }) async {
    final access = await _syncFolderSource.ensureReadAccess(
      prompt: requestReadAccess,
    );
    if (!access.isGranted) {
      if (requestReadAccess) {
        throw Exception(access.userMessage);
      }
      return BackupRunResult(
        uploadedCount: 0,
        skippedCount: 0,
        duplicateCount: 0,
        folderName: 'Library',
      );
    }

    await initializeStorage();
    if (!await _syncFolderSource.isConfigured()) {
      return BackupRunResult(
        uploadedCount: 0,
        skippedCount: 0,
        duplicateCount: 0,
        folderName: 'Library',
      );
    }
    final existingRecords = await _preferencesService.readSyncFolderRecords();
    final recordsByRelativePath = {
      for (final record in existingRecords) record.relativePath: record,
    };
    // Filter here rather than inside the upload loop so `seenPaths` below stays
    // clean too: a stale record pointing into the hidden trash then gets pruned
    // instead of being kept alive by its own bogus entry. A source that leaks
    // these paths would otherwise re-upload everything the user just trashed.
    final entries = [
      for (final entry in await _syncFolderSource.listEntries())
        if (!isInternalHiddenSyncPath(entry.relativePath)) entry,
    ];
    final pendingEntries = <SyncFolderEntry>[];

    var uploadedCount = 0;
    var skippedCount = 0;
    var duplicateCount = 0;
    var uploadedSinceCheckpoint = 0;

    for (final entry in entries) {
      if (!_isSupportedFile(entry.relativePath)) {
        skippedCount++;
        continue;
      }

      final existingRecord = recordsByRelativePath[entry.relativePath];
      if (existingRecord != null &&
          existingRecord.trashedAt == null &&
          _sameFile(entry, existingRecord)) {
        skippedCount++;
        continue;
      }

      pendingEntries.add(entry);
    }

    AppLog.i(
      LogChannel.backup,
      'backup scan: ${entries.length} visible entr(ies), '
      '${pendingEntries.length} to upload, $skippedCount skipped',
    );
    uploadCallbacks?.onPendingEntries?.call(List.unmodifiable(pendingEntries));

    try {
      for (final entry in pendingEntries) {
        _throwIfCanceled(cancelToken);
        uploadCallbacks?.onItemStarted?.call(entry);

        List<UploadResult> outcomes;
        final preparedPath = await _syncFolderSource.prepareUpload(entry);
        try {
          // A renamed or moved file is new by path but known by its bytes:
          // ask first, and skip the upload when the server already has them.
          final known = await _lookupByHash(
            session,
            entry: entry,
            preparedPath: preparedPath,
            cancelToken: cancelToken,
          );
          _throwIfCanceled(cancelToken);
          outcomes = known != null
              ? [known]
              : await _uploadWithRetry(
                  session,
                  preparedPath,
                  clientAssetId: entry.relativePath,
                  cancelToken: cancelToken,
                  onSendProgress: (sentBytes, totalBytes, _) {
                    uploadCallbacks?.onItemProgress?.call(
                      entry,
                      sentBytes,
                      totalBytes,
                    );
                  },
                );
        } finally {
          await _syncFolderSource.releasePreparedUpload(preparedPath);
        }

        final uploadedAt = DateTime.now();
        var record = BackupRecord(
          relativePath: entry.relativePath,
          modifiedAt: entry.modifiedAt,
          sizeBytes: entry.sizeBytes,
          uploadedAt: uploadedAt,
          mediaId: outcomes.isNotEmpty ? outcomes.first.mediaId : null,
        );
        // Trash wins: the server kept these bytes in its Trash, so the folder
        // must not show them as active. A later server restore brings the file
        // back through restoreMediaFromTrash.
        if (outcomes.isNotEmpty && outcomes.first.trashed) {
          record = await _moveRecordToHiddenTrash(
            record: record,
            entry: entry,
            now: uploadedAt,
            reason: 'trashed-duplicate',
          );
          AppLog.i(
            LogChannel.backup,
            'backup: ${entry.relativePath} duplicates a trashed item; '
            '${record.trashedAt != null ? 'moved to hidden trash' : 'tombstoned'}',
          );
        }
        recordsByRelativePath[entry.relativePath] = record;
        uploadedCount++;
        uploadedSinceCheckpoint++;
        if (outcomes.isNotEmpty && outcomes.first.duplicate) {
          duplicateCount++;
        }
        if (outcomes.isNotEmpty) {
          uploadCallbacks?.onItemCompleted?.call(entry, outcomes.first);
        }

        if (uploadedSinceCheckpoint >= _checkpointEvery) {
          await _preferencesService.writeSyncFolderRecords(
            recordsByRelativePath.values.toList(growable: false),
          );
          uploadedSinceCheckpoint = 0;
        }
      }
    } catch (error) {
      if (_isCanceled(error) && uploadedSinceCheckpoint > 0) {
        await _preferencesService.writeSyncFolderRecords(
          recordsByRelativePath.values.toList(growable: false),
        );
      }
      rethrow;
    }

    final seenPaths = entries.map((entry) => entry.relativePath).toSet();
    recordsByRelativePath.removeWhere(
      (path, record) => record.trashedAt == null && !seenPaths.contains(path),
    );

    await _preferencesService.writeSyncFolderRecords(
      recordsByRelativePath.values.toList(growable: false),
    );

    final updatedSettings = (await readSettings()).copyWith(
      lastCompletedAt: DateTime.now(),
      lastUploadedCount: uploadedCount,
      lastSkippedCount: skippedCount,
    );
    await _preferencesService.writeBackupSettings(updatedSettings);

    return BackupRunResult(
      uploadedCount: uploadedCount,
      skippedCount: skippedCount,
      duplicateCount: duplicateCount,
      folderName: 'Library',
    );
  }

  /// The server's item with this file's bytes, or null to upload. Only an
  /// optimisation - the upload stays the authority - so any failure other
  /// than cancellation falls back to uploading, which has its own retries.
  Future<UploadResult?> _lookupByHash(
    AppSession session, {
    required SyncFolderEntry entry,
    required String preparedPath,
    CancelToken? cancelToken,
  }) async {
    try {
      final hash = await _contentHasher(preparedPath);
      _throwIfCanceled(cancelToken);
      final known = await _apiClient.findMediaByHash(
        session,
        sha256: hash,
        cancelToken: cancelToken,
      );
      if (known != null) {
        AppLog.i(
          LogChannel.backup,
          'backup: ${entry.relativePath} already on server as '
          '${known.mediaId}; upload skipped',
        );
      }
      return known;
    } catch (error, stack) {
      if (_isCanceled(error)) {
        rethrow;
      }
      AppLog.w(
        LogChannel.backup,
        'backup: by-hash lookup for ${entry.relativePath} failed; uploading',
        error: error,
        stackTrace: stack,
      );
      return null;
    }
  }

  Future<List<UploadResult>> _uploadWithRetry(
    AppSession session,
    String preparedPath, {
    required String clientAssetId,
    CancelToken? cancelToken,
    void Function(int sentBytes, int totalBytes, String fileName)?
    onSendProgress,
  }) async {
    Object? lastError;
    StackTrace? lastStack;
    for (var attempt = 0; attempt < _uploadAttempts; attempt++) {
      try {
        return await _apiClient.uploadFiles(
          session,
          [preparedPath],
          clientAssetIds: [clientAssetId],
          cancelToken: cancelToken,
          onSendProgress: onSendProgress,
        );
      } catch (error, stack) {
        if (_isCanceled(error)) {
          rethrow;
        }
        if (!_isTransient(error) || attempt == _uploadAttempts - 1) {
          rethrow;
        }
        lastError = error;
        lastStack = stack;
        await _delay(Duration(milliseconds: 500 * (1 << attempt)));
      }
    }
    if (lastError != null) {
      Error.throwWithStackTrace(lastError, lastStack ?? StackTrace.current);
    }
    throw StateError('upload failed after retries');
  }

  bool _isTransient(Object error) {
    if (ApiClient.isUnauthorized(error)) {
      return false;
    }
    final message = error.toString().toLowerCase();
    if (message.contains('timeout') ||
        message.contains('socket') ||
        message.contains('connection')) {
      return true;
    }
    return _hasTransientStatus(error);
  }

  void _throwIfCanceled(CancelToken? cancelToken) {
    if (cancelToken?.isCancelled != true) {
      return;
    }
    throw DioException(
      requestOptions: RequestOptions(path: '/api/upload'),
      type: DioExceptionType.cancel,
      error: cancelToken?.cancelError,
    );
  }

  bool _isCanceled(Object error) {
    return error is DioException && error.type == DioExceptionType.cancel;
  }

  bool _hasTransientStatus(Object error) {
    try {
      final dynamic dyn = error;
      final status = dyn.response?.statusCode as int?;
      if (status == null) {
        return false;
      }
      return status >= 500 && status < 600;
    } catch (_) {
      return false;
    }
  }

  bool _sameFile(SyncFolderEntry entry, BackupRecord record) {
    return _sameModifiedAt(entry.modifiedAt, record.modifiedAt) &&
        entry.sizeBytes == record.sizeBytes;
  }

  /// Whether two modification times describe the same file version.
  ///
  /// Compared at **second** granularity, because the two sources disagree below
  /// it: a filesystem `stat` carries sub-second precision (`19:38:58.022`) while
  /// MediaStore's `DATE_MODIFIED` is whole seconds, which the Android bridge
  /// multiplies back up to `19:38:58.000`. An exact `isAtSameMomentAs` therefore
  /// never matched for a record written from one source and re-listed from the
  /// other — so *every* file looked modified and the entire sync folder was
  /// re-uploaded on every backup run. That is what made trashed media reappear
  /// one by one, each as a fresh duplicate carrying an offline badge.
  static bool _sameModifiedAt(DateTime a, DateTime b) {
    return a.millisecondsSinceEpoch ~/ Duration.millisecondsPerSecond ==
        b.millisecondsSinceEpoch ~/ Duration.millisecondsPerSecond;
  }

  Future<BackupSettings> _initializeStorage() async {
    final settings = await readSettings();
    final targetVersion = _syncFolderSource.storageBackendVersion;
    if (settings.storageBackendVersion >= targetVersion) {
      return settings;
    }

    if (!await _syncFolderSource.isConfigured()) {
      return settings;
    }

    final access = await _syncFolderSource.ensureReadAccess(prompt: false);
    if (!access.isGranted) {
      return settings;
    }

    await _syncFolderSource.migrateLegacyFolder();
    await _syncFolderSource.rescanFolder();
    await _rewriteSyncFolderRecords();

    final updatedSettings = settings.copyWith(
      storageBackendVersion: targetVersion,
    );
    await _preferencesService.writeBackupSettings(updatedSettings);
    return updatedSettings;
  }

  Future<void> _rewriteSyncFolderRecords() async {
    final existingRecords = await _preferencesService.readSyncFolderRecords();
    if (existingRecords.isEmpty) {
      return;
    }

    final entriesByRelativePath = {
      for (final entry in await _syncFolderSource.listEntries())
        entry.relativePath: entry,
    };

    final rewrittenRecords = existingRecords
        .map((record) {
          final entry = entriesByRelativePath[record.relativePath];
          if (entry == null) {
            return record.trashedAt == null ? null : record;
          }
          if (entry.sizeBytes != record.sizeBytes) {
            return record;
          }

          return record.copyWith(
            modifiedAt: entry.modifiedAt,
            sizeBytes: entry.sizeBytes,
          );
        })
        .whereType<BackupRecord>()
        .toList(growable: false);

    await _preferencesService.writeSyncFolderRecords(rewrittenRecords);
  }

  bool _isSupportedFile(String path) {
    return supportedMediaExtensions.contains(p.extension(path).toLowerCase());
  }
}
