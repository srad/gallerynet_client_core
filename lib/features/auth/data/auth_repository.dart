import 'package:dio/dio.dart';

import 'package:gallerynet_client_core/core/db/local_store.dart';
import 'package:gallerynet_client_core/core/network/api_client.dart';
import 'package:gallerynet_client_core/core/storage/preferences_service.dart';
import 'package:gallerynet_client_core/core/storage/secure_storage_service.dart';
import '../../offline/data/offline_repository.dart';
import 'package:gallerynet_client_core/features/sync/data/mutation_outbox.dart';
import 'package:gallerynet_client_core/features/auth/domain/app_session.dart';

class AuthRepository {
  const AuthRepository({
    required ApiClient apiClient,
    required SecureStorageService secureStorage,
    required PreferencesService preferencesService,
    LocalStore? localStore,
    OfflineRepository? offlineRepository,
    MutationOutbox? mutationOutbox,
  }) : _apiClient = apiClient,
       _secureStorage = secureStorage,
       _preferencesService = preferencesService,
       _localStore = localStore,
       _offlineRepository = offlineRepository,
       _mutationOutbox = mutationOutbox;

  final ApiClient _apiClient;
  final SecureStorageService _secureStorage;
  final PreferencesService _preferencesService;
  final LocalStore? _localStore;
  final OfflineRepository? _offlineRepository;
  final MutationOutbox? _mutationOutbox;

  Future<AppSession?> restoreSession() async {
    final session = await _secureStorage.readSession();
    if (session == null) {
      return null;
    }

    try {
      await _apiClient.getBootstrap(session);
      return session;
    } on DioException catch (error) {
      if (ApiClient.isUnauthorized(error)) {
        await _secureStorage.clearSession();
        return null;
      }
      return session;
    }
  }

  Future<AppSession> joinDevice({
    required String baseUrl,
    required String code,
    required String deviceName,
  }) async {
    final deviceUuid = await _secureStorage.ensureDeviceUuid();
    final session = await _apiClient.joinDevice(
      baseUrl: baseUrl,
      code: code,
      deviceName: deviceName,
      deviceUuid: deviceUuid,
    );

    final existing = await _secureStorage.readSession();
    final sameAccount =
        existing != null &&
        existing.baseUrl == session.baseUrl &&
        existing.userId == session.userId;
    if (existing != null && !sameAccount) {
      await _clearLocalSessionData(clearSecureSession: true);
    }
    await _secureStorage.writeSession(session);
    return session;
  }

  Future<void> logout(AppSession? session) async {
    if (session != null) {
      try {
        await _apiClient.logout(session);
      } on DioException {
        // Clearing local credentials is enough for logout completion.
      }
    }
    await _clearLocalSessionData(clearSecureSession: true);
  }

  Future<void> _clearLocalSessionData({
    required bool clearSecureSession,
  }) async {
    if (clearSecureSession) {
      await _secureStorage.clearSession();
    }
    await _preferencesService.clearSyncCursor();
    final store = _localStore;
    if (store != null) {
      await store.purgeLibrary();
      await store.writeCursor(0);
    }
    await _offlineRepository?.clearAll();
    // Pending offline writes belong to the logged-out session — they must
    // not replay against whoever logs in next on this device.
    await _mutationOutbox?.clearAll();
  }
}
