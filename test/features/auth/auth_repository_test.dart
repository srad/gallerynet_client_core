import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:gallerynet_client_core/core/db/in_memory_local_store.dart';
import 'package:gallerynet_client_core/core/models/offline_item.dart';
import 'package:gallerynet_client_core/core/network/api_client.dart';
import 'package:gallerynet_client_core/core/storage/preferences_service.dart';
import 'package:gallerynet_client_core/core/storage/secure_storage_service.dart';
import 'package:gallerynet_client_core/features/auth/data/auth_repository.dart';
import 'package:gallerynet_client_core/features/auth/domain/app_session.dart';
import 'package:gallerynet_client_core/features/offline/data/offline_repository.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:gallerynet_client_core/testing.dart';

class _FakeApiClient extends ApiClient {
  int logoutCalls = 0;
  String? lastBaseUrl;
  String? lastDeviceName;
  String? lastDeviceUuid;
  String? lastCode;

  @override
  Future<AppSession> joinDevice({
    required String baseUrl,
    required String code,
    required String deviceName,
    required String deviceUuid,
  }) async {
    lastBaseUrl = baseUrl;
    lastCode = code;
    lastDeviceName = deviceName;
    lastDeviceUuid = deviceUuid;
    return AppSession(
      baseUrl: ApiClient.normalizeBaseUrl(baseUrl),
      token: 'join-token',
      userId: 'user-7',
      deviceName: deviceName,
      deviceUuid: deviceUuid,
    );
  }

  @override
  Future<void> logout(AppSession session) async {
    logoutCalls++;
  }
}

class _FakeSecureStorage implements SecureStorageService {
  AppSession? stored;
  int clearCalls = 0;
  String? deviceUuid;

  @override
  Future<AppSession?> readSession() async => stored;

  @override
  Future<String?> readBaseUrl() async => stored?.baseUrl;

  @override
  Future<void> writeSession(AppSession session) async {
    stored = session;
  }

  @override
  Future<String> ensureDeviceUuid() async {
    return deviceUuid ??= '11111111-2222-3333-4444-555555555555';
  }

  @override
  Future<void> clearSession() async {
    clearCalls++;
    stored = null;
    // Note: device UUID is intentionally preserved across logouts so a
    // re-login on the same device is recognized as the same identity.
  }
}

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues(<String, Object>{});
  });

  test('logout clears secure storage, prefs cursor, and LocalStore', () async {
    final api = _FakeApiClient();
    final storage = _FakeSecureStorage()..stored = testSession;
    final prefs = PreferencesService();
    await prefs.writeSyncCursor(42);

    final store = InMemoryLocalStore();
    await store.upsertMedia(buildMedia(id: 'to-be-purged'));
    await store.writeCursor(42);

    final repo = AuthRepository(
      apiClient: api,
      secureStorage: storage,
      preferencesService: prefs,
      localStore: store,
    );

    await repo.logout(testSession);

    expect(api.logoutCalls, 1);
    expect(storage.clearCalls, 1);
    expect(await prefs.readSyncCursor(), 0);
    expect(await store.allMedia(), isEmpty);
    expect(await store.readCursor(), 0);
  });

  test(
    'joinDevice redeems a code with the stable device uuid and stores the session',
    () async {
      final api = _FakeApiClient();
      final storage = _FakeSecureStorage();
      final prefs = PreferencesService();
      final repo = AuthRepository(
        apiClient: api,
        secureStorage: storage,
        preferencesService: prefs,
      );

      final session = await repo.joinDevice(
        baseUrl: 'gallery.example.com',
        code: 'ABCDE-12345',
        deviceName: 'Pixel Test',
      );

      expect(api.lastCode, 'ABCDE-12345');
      expect(api.lastDeviceUuid, '11111111-2222-3333-4444-555555555555');
      expect(session.token, 'join-token');
      expect(storage.stored?.token, 'join-token');
      expect(storage.stored?.userId, 'user-7');
    },
  );

  test('logout deletes pinned offline files and clears their index', () async {
    final tempDir = await Directory.systemTemp.createTemp(
      'gallerynet-logout-offline',
    );
    addTearDown(() async {
      if (await tempDir.exists()) {
        await tempDir.delete(recursive: true);
      }
    });

    final pinnedFile = File('${tempDir.path}/pinned.jpg')
      ..writeAsStringSync('pinned-bytes');

    final prefs = PreferencesService();
    await prefs.writeOfflineItems([
      OfflineItem(
        mediaId: 'm1',
        originalFilename: 'pinned.jpg',
        mediaType: 'image',
        localPath: pinnedFile.path,
        downloadedAt: DateTime.parse('2026-04-20T12:00:00Z'),
        sizeBytes: 12,
      ),
    ]);

    final api = _FakeApiClient();
    final storage = _FakeSecureStorage()..stored = testSession;

    final repo = AuthRepository(
      apiClient: api,
      secureStorage: storage,
      preferencesService: prefs,
      offlineRepository: OfflineRepository(prefs),
    );

    await repo.logout(testSession);

    expect(await pinnedFile.exists(), isFalse);
    expect(await prefs.readOfflineItems(), isEmpty);
  });
}
