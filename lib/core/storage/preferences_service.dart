import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../../features/backup/domain/backup_record.dart';
import '../../features/backup/domain/backup_settings.dart';
import '../models/app_color_mode.dart';
import '../models/media_view_preferences.dart';
import '../models/offline_item.dart';
import '../models/sync_preferences.dart';

class PreferencesService {
  static const _appColorModeKey = 'app_color_mode';
  static const _syncPreferencesKey = 'sync_preferences';
  static const _mediaViewPreferencesKey = 'media_view_preferences';
  static const _offlineItemsKey = 'offline_items';
  static const _backupSettingsKey = 'backup_settings';
  static const _syncFolderRecordsKey = 'sync_folder_records';
  static const _syncCursorKey = 'sync_cursor';
  static const _setupWizardCompletedKey = 'setup_wizard_completed';

  Future<int> readSyncCursor() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getInt(_syncCursorKey) ?? 0;
  }

  Future<void> writeSyncCursor(int cursor) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_syncCursorKey, cursor);
  }

  Future<void> clearSyncCursor() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_syncCursorKey);
  }

  Future<AppColorMode> readAppColorMode() async {
    final prefs = await SharedPreferences.getInstance();
    return AppColorMode.fromJson(prefs.getString(_appColorModeKey));
  }

  Future<void> writeAppColorMode(AppColorMode mode) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_appColorModeKey, mode.toJson());
  }

  Future<SyncPreferences> readSyncPreferences() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_syncPreferencesKey);
    if (raw == null || raw.isEmpty) {
      return SyncPreferences.defaults;
    }

    return SyncPreferences.fromJson(jsonDecode(raw) as Map<String, dynamic>);
  }

  Future<void> writeSyncPreferences(SyncPreferences preferences) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(
      _syncPreferencesKey,
      jsonEncode(preferences.toJson()),
    );
  }

  Future<MediaViewPreferences> readMediaViewPreferences() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_mediaViewPreferencesKey);
    if (raw == null || raw.isEmpty) {
      return MediaViewPreferences.defaults;
    }

    return MediaViewPreferences.fromJson(
      jsonDecode(raw) as Map<String, dynamic>,
    );
  }

  Future<void> writeMediaViewPreferences(
    MediaViewPreferences preferences,
  ) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(
      _mediaViewPreferencesKey,
      jsonEncode(preferences.toJson()),
    );
  }

  Future<List<OfflineItem>> readOfflineItems() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_offlineItemsKey);
    if (raw == null || raw.isEmpty) {
      return const [];
    }

    final data = jsonDecode(raw) as List<dynamic>;
    return data
        .cast<Map<String, dynamic>>()
        .map(OfflineItem.fromJson)
        .toList(growable: false);
  }

  Future<void> writeOfflineItems(List<OfflineItem> items) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(
      _offlineItemsKey,
      jsonEncode(items.map((item) => item.toJson()).toList(growable: false)),
    );
  }

  Future<BackupSettings> readBackupSettings() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_backupSettingsKey);
    if (raw == null || raw.isEmpty) {
      return BackupSettings.defaults;
    }

    return BackupSettings.fromJson(jsonDecode(raw) as Map<String, dynamic>);
  }

  Future<void> writeBackupSettings(BackupSettings settings) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_backupSettingsKey, jsonEncode(settings.toJson()));
  }

  Future<List<BackupRecord>> readSyncFolderRecords() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_syncFolderRecordsKey);
    if (raw == null || raw.isEmpty) {
      return const [];
    }

    final data = jsonDecode(raw) as List<dynamic>;
    return data
        .cast<Map<String, dynamic>>()
        .map(BackupRecord.fromJson)
        .toList(growable: false);
  }

  Future<void> writeSyncFolderRecords(List<BackupRecord> records) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(
      _syncFolderRecordsKey,
      jsonEncode(
        records.map((record) => record.toJson()).toList(growable: false),
      ),
    );
  }

  Future<bool> readSetupWizardCompleted() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_setupWizardCompletedKey) ?? false;
  }

  Future<void> writeSetupWizardCompleted(bool completed) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_setupWizardCompletedKey, completed);
  }
}
