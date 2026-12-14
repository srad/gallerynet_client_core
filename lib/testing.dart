/// Test doubles for the GalleryNet client engine.
///
/// Import this from a consumer's test suite:
///
/// ```dart
/// import 'package:gallerynet_client_core/testing.dart';
/// ```
///
/// These fakes are deliberately in `lib/` rather than `test/`: a package's own
/// `test/` directory is not visible to consumers, and both the mobile and
/// desktop apps need the same doubles. This is the `package:http/testing.dart`
/// pattern.
///
/// They are public API — a breaking change to a fake is a breaking change to
/// the package.
library;

import 'dart:async';
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:gallerynet_client_core/core/models/bootstrap_data.dart';
import 'package:gallerynet_client_core/core/models/app_color_mode.dart';
import 'package:gallerynet_client_core/core/models/folder_entry.dart';
import 'package:gallerynet_client_core/core/models/library_stats.dart';
import 'package:gallerynet_client_core/core/models/media_summary.dart';
import 'package:gallerynet_client_core/core/models/media_view_preferences.dart';
import 'package:gallerynet_client_core/core/models/offline_item.dart';
import 'package:gallerynet_client_core/core/models/person_models.dart';
import 'package:gallerynet_client_core/core/models/sync_event_entry.dart';
import 'package:gallerynet_client_core/core/models/sync_preferences.dart';
import 'package:gallerynet_client_core/core/db/local_store.dart';
import 'package:gallerynet_client_core/core/network/api_client.dart';
import 'package:gallerynet_client_core/core/storage/preferences_service.dart';
import 'package:gallerynet_client_core/features/backup/data/backup_repository.dart';
import 'package:gallerynet_client_core/features/backup/data/sync_folder_source.dart';
import 'package:gallerynet_client_core/features/backup/domain/backup_record.dart';
import 'package:gallerynet_client_core/features/backup/domain/backup_run_result.dart';
import 'package:gallerynet_client_core/features/backup/domain/backup_settings.dart';
import 'package:gallerynet_client_core/core/storage/secure_storage_service.dart';
import 'package:gallerynet_client_core/features/auth/data/auth_repository.dart';
import 'package:gallerynet_client_core/features/auth/domain/app_session.dart';
import 'package:gallerynet_client_core/features/library/data/media_repository.dart';
import 'package:gallerynet_client_core/features/library/domain/media_feed_request.dart';
import 'package:gallerynet_client_core/features/offline/data/offline_repository.dart';
import 'package:gallerynet_client_core/features/people/data/people_repository.dart';
import 'package:gallerynet_client_core/features/sync/data/sync_repository.dart';

const testSession = AppSession(
  baseUrl: 'https://gallery.example.com',
  token: 'device-token',
  userId: 'user-1',
  deviceName: 'Pixel Test',
  deviceUuid: '11111111-2222-3333-4444-555555555555',
);

BootstrapData buildBootstrap({
  List<FolderEntry> folders = const [],
  int trashFiles = 0,
  int diskFreeBytes = 0,
  int diskTotalBytes = 0,
}) {
  return BootstrapData(
    serverVersion: '0.3.1',
    syncCursor: 42,
    folders: folders,
    stats: LibraryStats(
      totalFiles: 12,
      totalImages: 10,
      totalVideos: 2,
      favoriteFiles: 3,
      trashFiles: trashFiles,
      totalSizeBytes: 4096,
      diskFreeBytes: diskFreeBytes,
      diskTotalBytes: diskTotalBytes,
    ),
    wifiOnlyBackgroundUploads: true,
    wifiOnlyOfflineDownloads: true,
  );
}

MediaSummary buildMedia({
  String id = 'media-1',
  String originalFilename = 'sample.jpg',
  bool isFavorite = false,
  String mediaType = 'image',
  int? width = 100,
  int? height = 100,
}) {
  final extension = mediaType == 'video' ? '.mp4' : '.jpg';
  return MediaSummary(
    id: id,
    filename: 'ab/cd/$id$extension',
    originalFilename: originalFilename,
    mediaType: mediaType,
    uploadedAt: DateTime.parse('2026-04-19T12:00:00Z'),
    originalDate: DateTime.parse('2026-04-18T12:00:00Z'),
    sizeBytes: 1024,
    isFavorite: isFavorite,
    width: width,
    height: height,
  );
}

class FakeAuthRepository extends AuthRepository {
  FakeAuthRepository({AppSession? restoredSession, AppSession? loginResponse})
    : _restoredSession = restoredSession,
      _loginResponse = loginResponse ?? restoredSession ?? testSession,
      super(
        apiClient: ApiClient(),
        secureStorage: const SecureStorageService(),
        preferencesService: PreferencesService(),
      );

  final AppSession? _restoredSession;
  final AppSession _loginResponse;
  AppSession? loggedOutSession;
  String? lastLoginBaseUrl;
  String? lastLoginCode;
  String? lastLoginDeviceName;

  @override
  Future<AppSession?> restoreSession() async => _restoredSession;

  @override
  Future<AppSession> joinDevice({
    required String baseUrl,
    required String code,
    required String deviceName,
  }) async {
    lastLoginBaseUrl = baseUrl;
    lastLoginCode = code;
    lastLoginDeviceName = deviceName;
    return AppSession(
      baseUrl: ApiClient.normalizeBaseUrl(baseUrl),
      token: _loginResponse.token,
      userId: _loginResponse.userId,
      deviceName: deviceName,
      deviceUuid: _loginResponse.deviceUuid,
    );
  }

  @override
  Future<void> logout(AppSession? session) async {
    loggedOutSession = session;
  }
}

class FakeSyncRepository extends SyncRepository {
  FakeSyncRepository({
    required this.bootstrap,
    this.events = const [],
    int? currentCursor,
  }) : _currentCursor = currentCursor ?? bootstrap.syncCursor,
       super(apiClient: ApiClient(), preferencesService: PreferencesService());

  final BootstrapData bootstrap;
  final List<SyncEventEntry> events;
  int _currentCursor;

  @override
  Future<BootstrapData> getBootstrap(AppSession session) async => bootstrap;

  @override
  Future<List<SyncEventEntry>> getSyncChanges(AppSession session) async =>
      events;

  @override
  Future<List<SyncEventEntry>> fetchAndApplyAll(
    AppSession session,
    LocalStore store, {
    int maxPages = 100,
    int pageLimit = 200,
  }) async => events;

  @override
  Future<int> currentCursor() async => _currentCursor;

  @override
  Future<void> resetCursor() async {
    _currentCursor = 0;
  }
}

class FakeMediaRepository extends MediaRepository {
  FakeMediaRepository({
    this.items = const [],
    List<MediaSummary> trashItems = const [],
    this.trashError,
    this.favoriteError,
    this.restoreError,
    this.disposeError,
    this.emptyTrashError,
  }) : _trashItems = List.of(trashItems),
       super(ApiClient());

  final List<MediaSummary> items;
  final List<MediaSummary> _trashItems;
  final Object? trashError;
  final Object? favoriteError;
  final Object? restoreError;
  final Object? disposeError;
  final Object? emptyTrashError;
  String? toggledMediaId;
  bool? toggledFavoriteValue;
  String? trashedMediaId;
  final List<String> restoredMediaIds = [];
  final List<String> disposedMediaIds = [];
  int emptyTrashCalls = 0;
  final List<FolderEntry> createdFolders = [];
  final List<String> deletedFolderIds = [];
  List<String> reorderedFolderIds = const [];
  final List<String> uploadedPaths = [];
  String? uploadedFolderId;

  @override
  Future<List<MediaSummary>> fetchMedia(
    AppSession session,
    MediaFeedRequest request,
  ) async {
    return items;
  }

  @override
  Future<WriteOutcome> toggleFavorite(
    AppSession session,
    String mediaId,
    bool favorite,
  ) async {
    if (favoriteError != null) {
      throw favoriteError!;
    }
    toggledMediaId = mediaId;
    toggledFavoriteValue = favorite;
    return WriteOutcome.synced;
  }

  @override
  Future<WriteOutcome> moveToTrash(AppSession session, String mediaId) async {
    if (trashError != null) {
      throw trashError!;
    }
    trashedMediaId = mediaId;
    return WriteOutcome.synced;
  }

  @override
  Future<List<MediaSummary>> fetchTrash(
    AppSession session, {
    int page = 1,
    int limit = 60,
    MediaTypeFilter mediaType = MediaTypeFilter.all,
    bool sortAscending = false,
  }) async {
    final filtered = switch (mediaType) {
      MediaTypeFilter.all => _trashItems,
      MediaTypeFilter.photos =>
        _trashItems.where((item) => item.isImage).toList(growable: false),
      MediaTypeFilter.videos =>
        _trashItems.where((item) => item.isVideo).toList(growable: false),
    };
    final start = (page - 1) * limit;
    if (start >= filtered.length) {
      return const [];
    }
    final end = (start + limit).clamp(0, filtered.length);
    return filtered.sublist(start, end);
  }

  final List<String> bulkTrashedMediaIds = [];

  @override
  Future<List<String>> moveManyToTrash(
    AppSession session,
    List<String> mediaIds,
  ) async {
    if (trashError != null) {
      throw trashError!;
    }
    bulkTrashedMediaIds.addAll(mediaIds);
    return List.of(mediaIds);
  }

  @override
  Future<int> restoreFromTrash(
    AppSession session,
    List<String> mediaIds,
  ) async {
    if (restoreError != null) {
      throw restoreError!;
    }
    restoredMediaIds.addAll(mediaIds);
    _trashItems.removeWhere((item) => mediaIds.contains(item.id));
    return mediaIds.length;
  }

  @override
  Future<int> disposeFromTrash(
    AppSession session,
    List<String> mediaIds,
  ) async {
    if (disposeError != null) {
      throw disposeError!;
    }
    disposedMediaIds.addAll(mediaIds);
    _trashItems.removeWhere((item) => mediaIds.contains(item.id));
    return mediaIds.length;
  }

  @override
  Future<int> emptyTrash(AppSession session) async {
    if (emptyTrashError != null) {
      throw emptyTrashError!;
    }
    emptyTrashCalls++;
    final deleted = _trashItems.length;
    _trashItems.clear();
    return deleted;
  }

  @override
  Future<FolderEntry> createFolder(AppSession session, String name) async {
    final folder = FolderEntry(
      id: 'folder-${createdFolders.length + 1}',
      name: name,
      createdAt: DateTime.parse('2026-04-19T12:00:00Z'),
      itemCount: 0,
      sortOrder: createdFolders.length,
    );
    createdFolders.add(folder);
    return folder;
  }

  @override
  Future<void> deleteFolder(AppSession session, String folderId) async {
    deletedFolderIds.add(folderId);
  }

  @override
  Future<void> reorderFolders(
    AppSession session,
    List<String> folderIds,
  ) async {
    reorderedFolderIds = List.of(folderIds);
  }

  String? addedFolderId;
  List<String> addedFolderMediaIds = const [];

  @override
  Future<WriteOutcome> addMediaToFolder(
    AppSession session,
    String folderId,
    List<String> mediaIds,
  ) async {
    addedFolderId = folderId;
    addedFolderMediaIds = List.of(mediaIds);
    return WriteOutcome.synced;
  }

  @override
  Future<List<UploadResult>> uploadFiles(
    AppSession session,
    List<String> filePaths, {
    String? folderId,
    void Function(int completed, int total, String fileName)? onFileComplete,
    void Function(int sentBytes, int totalBytes, String fileName)?
    onSendProgress,
    CancelToken? cancelToken,
  }) async {
    uploadedPaths.addAll(filePaths);
    uploadedFolderId = folderId;
    for (var i = 0; i < filePaths.length; i++) {
      onSendProgress?.call(1, 1, filePaths[i]);
      onFileComplete?.call(i + 1, filePaths.length, filePaths[i]);
    }
    return [for (final _ in filePaths) const UploadResult(mediaId: 'uploaded')];
  }
}

class FakeOfflineRepository extends OfflineRepository {
  FakeOfflineRepository({List<OfflineItem> items = const []})
    : _items = List.of(items),
      super(PreferencesService());

  final List<OfflineItem> _items;

  @override
  Future<List<OfflineItem>> readAll() async => List.unmodifiable(_items);

  @override
  Future<void> upsert(OfflineItem item) async {
    _items.removeWhere((existing) => existing.mediaId == item.mediaId);
    _items.insert(0, item);
  }

  @override
  Future<void> remove(String mediaId) async {
    _items.removeWhere((item) => item.mediaId == mediaId);
  }
}

class FakePreferencesService extends PreferencesService {
  FakePreferencesService({
    this.appColorMode = AppColorMode.defaults,
    this.syncPreferences = SyncPreferences.defaults,
    this.mediaViewPreferences = MediaViewPreferences.defaults,
    this.backupSettings = BackupSettings.defaults,
    this.setupWizardCompleted = true,
    List<BackupRecord> syncFolderRecords = const [],
  }) : _syncFolderRecords = List.of(syncFolderRecords);

  AppColorMode appColorMode;
  SyncPreferences syncPreferences;
  MediaViewPreferences mediaViewPreferences;
  BackupSettings backupSettings;
  bool setupWizardCompleted;
  int syncCursor = 0;
  final List<BackupRecord> _syncFolderRecords;

  @override
  Future<int> readSyncCursor() async => syncCursor;

  @override
  Future<void> writeSyncCursor(int cursor) async {
    syncCursor = cursor;
  }

  @override
  Future<void> clearSyncCursor() async {
    syncCursor = 0;
  }

  @override
  Future<AppColorMode> readAppColorMode() async => appColorMode;

  @override
  Future<void> writeAppColorMode(AppColorMode mode) async {
    appColorMode = mode;
  }

  @override
  Future<SyncPreferences> readSyncPreferences() async => syncPreferences;

  @override
  Future<void> writeSyncPreferences(SyncPreferences preferences) async {
    syncPreferences = preferences;
  }

  @override
  Future<MediaViewPreferences> readMediaViewPreferences() async =>
      mediaViewPreferences;

  @override
  Future<void> writeMediaViewPreferences(
    MediaViewPreferences preferences,
  ) async {
    mediaViewPreferences = preferences;
  }

  @override
  Future<BackupSettings> readBackupSettings() async => backupSettings;

  @override
  Future<void> writeBackupSettings(BackupSettings settings) async {
    backupSettings = settings;
  }

  @override
  Future<List<BackupRecord>> readSyncFolderRecords() async {
    return List.unmodifiable(_syncFolderRecords);
  }

  @override
  Future<void> writeSyncFolderRecords(List<BackupRecord> records) async {
    _syncFolderRecords
      ..clear()
      ..addAll(records);
  }

  @override
  Future<bool> readSetupWizardCompleted() async => setupWizardCompleted;

  @override
  Future<void> writeSetupWizardCompleted(bool completed) async {
    setupWizardCompleted = completed;
  }
}

class FakeBackupRepository extends BackupRepository {
  FakeBackupRepository({
    BackupSettings settings = BackupSettings.defaults,
    this.syncFolderPathValue = '/tmp/GalleryNet Sync',
    this.isConfiguredValue = true,
    this.chooseFolderResult = true,
    this.syncFolderAccessResult = SyncFolderReadAccess.granted,
    this.runResult = const BackupRunResult(
      uploadedCount: 2,
      skippedCount: 1,
      folderName: 'Library',
    ),
    this.runError,
  }) : _settings = settings,
       super(
         apiClient: ApiClient(),
         preferencesService: PreferencesService(),
         syncFolderSource: NoopSyncFolderSource(),
       );

  BackupSettings _settings;
  final String syncFolderPathValue;
  bool isConfiguredValue;
  final bool chooseFolderResult;
  SyncFolderReadAccess syncFolderAccessResult;
  final BackupRunResult runResult;
  final Object? runError;
  bool runCalled = false;
  bool chooseFolderCalled = false;
  int ensureSyncFolderAccessCalls = 0;
  bool? lastEnsureSyncFolderAccessPrompt;
  final List<String> importedPaths = [];
  final Map<String, String> importedUploadedMediaIds = {};

  @override
  Future<BackupSettings> initializeStorage() async => _settings;

  @override
  Future<BackupSettings> readSettings() async => _settings;

  @override
  Future<BackupSettings> setEnabled(bool value) async {
    _settings = _settings.copyWith(enabled: value);
    return _settings;
  }

  @override
  Future<bool> isSyncFolderConfigured() async => isConfiguredValue;

  @override
  Future<SyncFolderReadAccess> ensureSyncFolderAccess({
    bool prompt = true,
  }) async {
    ensureSyncFolderAccessCalls++;
    lastEnsureSyncFolderAccessPrompt = prompt;
    return syncFolderAccessResult;
  }

  @override
  Future<bool> chooseSyncFolder() async {
    chooseFolderCalled = true;
    if (chooseFolderResult) {
      isConfiguredValue = true;
    }
    return chooseFolderResult;
  }

  @override
  Future<String> syncFolderPath() async => syncFolderPathValue;

  @override
  Future<List<SyncFolderEntry>> importFiles(List<String> sourcePaths) async {
    importedPaths.addAll(sourcePaths);
    return [
      for (final path in sourcePaths)
        SyncFolderEntry(
          sourceId: path,
          relativePath: path.split(RegExp(r'[\\/]')).last,
          modifiedAt: DateTime.parse('2026-04-19T12:00:00Z'),
          sizeBytes: 1,
        ),
    ];
  }

  @override
  Future<List<SyncFolderEntry>> importUploadedFiles({
    required Map<String, String> mediaIdBySourcePath,
  }) async {
    importedUploadedMediaIds.addAll(mediaIdBySourcePath);
    return importFiles(mediaIdBySourcePath.keys.toList());
  }

  @override
  Future<Stream<void>> watchSyncFolder() async => const Stream.empty();

  @override
  Future<List<OfflineItem>> listLocalOfflineItems() async => const [];

  @override
  Future<BackupRunResult> backupNewAssets(
    AppSession session, {
    bool requestReadAccess = true,
    BackupUploadCallbacks? uploadCallbacks,
    CancelToken? cancelToken,
  }) async {
    runCalled = true;
    if (runError != null) {
      throw runError!;
    }

    _settings = _settings.copyWith(
      lastCompletedAt: DateTime.parse('2026-04-19T12:00:00Z'),
      lastUploadedCount: runResult.uploadedCount,
      lastSkippedCount: runResult.skippedCount,
    );
    return runResult;
  }
}

class NoopSyncFolderSource extends SyncFolderSource {
  @override
  Future<String> displayPath() async => Directory.systemTemp.path;

  @override
  Future<List<SyncFolderEntry>> importFiles(List<String> sourcePaths) async {
    return [
      for (final path in sourcePaths)
        SyncFolderEntry(
          sourceId: path,
          relativePath: path.split(RegExp(r'[\\/]')).last,
          modifiedAt: DateTime.parse('2026-04-19T12:00:00Z'),
          sizeBytes: 1,
        ),
    ];
  }

  @override
  Future<List<SyncFolderEntry>> listEntries() async => const [];

  @override
  Future<Stream<void>> watch() async => const Stream.empty();

  @override
  Future<String> prepareUpload(SyncFolderEntry entry) async => entry.sourceId;
}

class FakePeopleRepository extends PeopleRepository {
  FakePeopleRepository({
    this.people = const [],
    FaceStats? stats,
    this.unassigned = const [],
  }) : _stats =
           stats ??
           const FaceStats(
             totalFaces: 0,
             totalPeople: 0,
             namedPeople: 0,
             hiddenPeople: 0,
             unassignedFaces: 0,
             ungroupedFaces: 0,
             totalMedia: 10,
             scannedMedia: 10,
             phase: 'idle',
           ),
       super(ApiClient());

  final List<PersonWithFace> people;
  final FaceStats _stats;
  final List<FaceWithMedia> unassigned;
  int clusterCalls = 0;
  double? lastClusterSimilarity;
  String? lastClusterMode;
  int resetCalls = 0;
  int cleanupCalls = 0;
  final List<String> deletedIds = [];

  /// When set, `resetFaceIndex` and `cleanupOrphanedPeople` await this
  /// completer instead of resolving instantly. Lets tests pump frames
  /// while `_isResetting` is true to assert the overlay layout.
  Completer<void>? pendingReset;

  @override
  Future<List<PersonWithFace>> listPeople(AppSession session) async => people;

  @override
  Future<FaceStats> stats(AppSession session) async => _stats;

  @override
  Future<List<FaceWithMedia>> unassignedFaces(AppSession session) async =>
      unassigned;

  @override
  Future<void> clusterFaces(
    AppSession session, {
    double similarity = 55.0,
    String mode = 'recluster_auto',
  }) async {
    clusterCalls++;
    lastClusterSimilarity = similarity;
    lastClusterMode = mode;
  }

  @override
  Future<List<FaceMergeSuggestion>> getReviewSuggestions(
    AppSession session, {
    int limit = 50,
    int offset = 0,
  }) async => [];

  @override
  Future<void> resetFaceIndex(AppSession session) async {
    resetCalls++;
    if (pendingReset != null) await pendingReset!.future;
  }

  @override
  Future<void> cleanupOrphanedPeople(AppSession session) async {
    cleanupCalls++;
    if (pendingReset != null) await pendingReset!.future;
  }

  @override
  Future<void> deletePerson(AppSession session, String id) async {
    deletedIds.add(id);
  }

  @override
  Future<void> cancelFaceScan(AppSession session) async {}

  @override
  Future<PersonEntry> createPerson(AppSession session, String name) async =>
      PersonEntry(
        id: 'new-$name',
        name: name,
        isHidden: false,
        faceCount: 0,
        confirmedFaceCount: 0,
      );

  @override
  Future<void> mergePeople(
    AppSession session, {
    required String sourceId,
    required String targetId,
  }) async {}

  @override
  Future<void> updatePerson(
    AppSession session,
    String id, {
    String? name,
    bool? isHidden,
    String? representativeFaceId,
  }) async {}

  @override
  Future<int> classifyFaces(AppSession session) async => 0;
}
