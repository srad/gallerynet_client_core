import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:uuid/uuid.dart';

import '../../features/auth/domain/app_session.dart';

class SecureStorageService {
  const SecureStorageService() : _storage = const FlutterSecureStorage();

  static const _baseUrlKey = 'base_url';
  static const _tokenKey = 'device_token';
  static const _userIdKey = 'user_id';
  static const _deviceNameKey = 'device_name';
  static const _deviceUuidKey = 'device_uuid';

  final FlutterSecureStorage _storage;

  Future<AppSession?> readSession() async {
    final values = await _storage.readAll();
    final baseUrl = values[_baseUrlKey];
    final token = values[_tokenKey];
    final userId = values[_userIdKey];
    final deviceName = values[_deviceNameKey];
    final deviceUuid = values[_deviceUuidKey];

    if (baseUrl == null ||
        token == null ||
        userId == null ||
        deviceName == null ||
        deviceUuid == null) {
      return null;
    }

    return AppSession(
      baseUrl: baseUrl,
      token: token,
      userId: userId,
      deviceName: deviceName,
      deviceUuid: deviceUuid,
    );
  }

  Future<String?> readBaseUrl() {
    return _storage.read(key: _baseUrlKey);
  }

  Future<void> writeSession(AppSession session) async {
    await _storage.write(key: _baseUrlKey, value: session.baseUrl);
    await _storage.write(key: _tokenKey, value: session.token);
    await _storage.write(key: _userIdKey, value: session.userId);
    await _storage.write(key: _deviceNameKey, value: session.deviceName);
    await _storage.write(key: _deviceUuidKey, value: session.deviceUuid);
  }

  /// Read the stable device UUID if one was previously generated, otherwise
  /// generate a fresh v4 UUID and persist it. Called during login so the
  /// returned UUID can be sent to the server; subsequent logins reuse the
  /// same value so the server sees the same device identity across reinstalls
  /// that preserve secure storage.
  Future<String> ensureDeviceUuid() async {
    final existing = await _storage.read(key: _deviceUuidKey);
    if (existing != null && existing.isNotEmpty) {
      return existing;
    }
    final fresh = const Uuid().v4();
    await _storage.write(key: _deviceUuidKey, value: fresh);
    return fresh;
  }

  /// Logout clears the bearer token + human-readable device name but keeps
  /// the device UUID, so if the same user logs back in the server recognizes
  /// them as the same device (cursor preserved, no folder duplication).
  Future<void> clearSession() async {
    await _storage.delete(key: _tokenKey);
    await _storage.delete(key: _userIdKey);
    await _storage.delete(key: _deviceNameKey);
  }
}
