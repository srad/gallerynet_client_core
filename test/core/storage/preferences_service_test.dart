import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:gallerynet_client_core/core/models/app_color_mode.dart';
import 'package:gallerynet_client_core/core/models/media_view_preferences.dart';
import 'package:gallerynet_client_core/core/models/offline_item.dart';
import 'package:gallerynet_client_core/core/models/sync_preferences.dart';
import 'package:gallerynet_client_core/core/storage/preferences_service.dart';
import 'package:gallerynet_client_core/features/backup/domain/backup_record.dart';
import 'package:gallerynet_client_core/features/backup/domain/backup_settings.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Every reader here has three paths worth pinning: a value written by this
/// app, an absent key on a fresh install, and an empty string left behind by an
/// interrupted write. The last one is the reason each reader checks
/// `isEmpty` as well as null — `jsonDecode('')` throws.
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late PreferencesService service;

  setUp(() {
    SharedPreferences.setMockInitialValues({});
    service = PreferencesService();
  });

  Future<void> seedRaw(String key, String value) async {
    SharedPreferences.setMockInitialValues({key: value});
  }

  group('sync cursor', () {
    test('reads 0 before anything is written', () async {
      expect(await service.readSyncCursor(), 0);
    });

    test('round-trips a written cursor', () async {
      await service.writeSyncCursor(42);

      expect(await service.readSyncCursor(), 42);
    });

    test('clearing returns it to 0', () async {
      await service.writeSyncCursor(42);
      await service.clearSyncCursor();

      expect(await service.readSyncCursor(), 0);
    });

    test('a later write wins', () async {
      await service.writeSyncCursor(1);
      await service.writeSyncCursor(9);

      expect(await service.readSyncCursor(), 9);
    });
  });

  group('app color mode', () {
    test('defaults to system', () async {
      expect(await service.readAppColorMode(), AppColorMode.system);
    });

    test('round-trips every mode', () async {
      for (final mode in AppColorMode.values) {
        await service.writeAppColorMode(mode);
        expect(await service.readAppColorMode(), mode);
      }
    });

    test('an unrecognised stored value reads as system', () async {
      await seedRaw('app_color_mode', 'sepia');

      expect(await service.readAppColorMode(), AppColorMode.system);
    });
  });

  group('sync preferences', () {
    test('defaults deny cellular before anything is written', () async {
      final prefs = await service.readSyncPreferences();

      expect(prefs.allowCellularUploads, isFalse);
      expect(prefs.allowCellularDownloads, isFalse);
    });

    test('round-trips', () async {
      await service.writeSyncPreferences(
        const SyncPreferences(
          allowCellularUploads: true,
          allowCellularDownloads: false,
        ),
      );

      final prefs = await service.readSyncPreferences();

      expect(prefs.allowCellularUploads, isTrue);
      expect(prefs.allowCellularDownloads, isFalse);
    });

    test('an empty stored string falls back rather than throwing', () async {
      await seedRaw('sync_preferences', '');

      expect(
        (await service.readSyncPreferences()).allowCellularUploads,
        isFalse,
      );
    });
  });

  group('media view preferences', () {
    test('defaults before anything is written', () async {
      final prefs = await service.readMediaViewPreferences();

      expect(prefs.tileSize, MediaViewPreferences.defaults.tileSize);
      expect(prefs.sortAscending, isFalse);
    });

    test('round-trips', () async {
      await service.writeMediaViewPreferences(
        const MediaViewPreferences(
          tileSize: MediaTileSize.large,
          mediaType: MediaTypeFilter.photos,
          sortBy: MediaSortField.size,
          sortAscending: true,
        ),
      );

      final prefs = await service.readMediaViewPreferences();

      expect(prefs.tileSize, MediaTileSize.large);
      expect(prefs.mediaType, MediaTypeFilter.photos);
      expect(prefs.sortBy, MediaSortField.size);
      expect(prefs.sortAscending, isTrue);
    });

    test('an empty stored string falls back rather than throwing', () async {
      await seedRaw('media_view_preferences', '');

      expect(
        (await service.readMediaViewPreferences()).tileSize,
        MediaTileSize.medium,
      );
    });
  });

  group('offline items', () {
    OfflineItem item(String id) => OfflineItem(
      mediaId: id,
      originalFilename: '$id.jpg',
      mediaType: 'image',
      localPath: '/tmp/$id.jpg',
      downloadedAt: DateTime.utc(2026, 8, 5),
      sizeBytes: 10,
    );

    test('reads empty before anything is written', () async {
      expect(await service.readOfflineItems(), isEmpty);
    });

    test('round-trips a list, preserving order', () async {
      await service.writeOfflineItems([item('a'), item('b')]);

      final items = await service.readOfflineItems();

      expect(items.map((i) => i.mediaId), ['a', 'b']);
      expect(items.first.localPath, '/tmp/a.jpg');
      expect(items.first.sizeBytes, 10);
    });

    test(
      'isFromSyncFolder is not persisted — it is always false on read',
      () async {
        await service.writeOfflineItems([
          OfflineItem(
            mediaId: 'a',
            originalFilename: 'a.jpg',
            mediaType: 'image',
            localPath: '/tmp/a.jpg',
            downloadedAt: DateTime.utc(2026, 8, 5),
            sizeBytes: 10,
            isFromSyncFolder: true,
          ),
        ]);

        expect(
          (await service.readOfflineItems()).single.isFromSyncFolder,
          isFalse,
        );
      },
    );

    test('an empty stored string reads as an empty list', () async {
      await seedRaw('offline_items', '');

      expect(await service.readOfflineItems(), isEmpty);
    });

    test('writing an empty list clears the stored items', () async {
      await service.writeOfflineItems([item('a')]);
      await service.writeOfflineItems([]);

      expect(await service.readOfflineItems(), isEmpty);
    });
  });

  group('backup settings', () {
    test('defaults before anything is written', () async {
      final settings = await service.readBackupSettings();

      expect(settings.enabled, isFalse);
      expect(settings.lastCompletedAt, isNull);
      expect(settings.storageBackendVersion, 0);
    });

    test('round-trips including the per-backend version map', () async {
      await service.writeBackupSettings(
        BackupSettings(
          enabled: true,
          lastCompletedAt: DateTime.utc(2026, 8, 5),
          lastUploadedCount: 3,
          lastSkippedCount: 4,
          storageBackendVersion: 2,
          storageBackendVersions: const {'android_shared': 2},
        ),
      );

      final settings = await service.readBackupSettings();

      expect(settings.enabled, isTrue);
      expect(settings.lastCompletedAt, DateTime.utc(2026, 8, 5));
      expect(settings.lastUploadedCount, 3);
      expect(settings.lastSkippedCount, 4);
      expect(settings.storageBackendVersion, 2);
      expect(settings.storageBackendVersions, {'android_shared': 2});
    });

    test('a null lastCompletedAt survives the round-trip as null', () async {
      await service.writeBackupSettings(BackupSettings.defaults);

      expect((await service.readBackupSettings()).lastCompletedAt, isNull);
    });

    test(
      'a non-numeric backend version entry is dropped, not crashed on',
      () async {
        await seedRaw(
          'backup_settings',
          jsonEncode({
            'enabled': true,
            'storage_backend_versions': {'good': 1, 'bad': 'two'},
          }),
        );

        final settings = await service.readBackupSettings();

        expect(settings.storageBackendVersions, {'good': 1});
      },
    );

    test('an empty stored string falls back to defaults', () async {
      await seedRaw('backup_settings', '');

      expect((await service.readBackupSettings()).enabled, isFalse);
    });
  });

  group('sync folder records', () {
    BackupRecord record(String path) => BackupRecord(
      relativePath: path,
      modifiedAt: DateTime.utc(2026, 8, 5, 10),
      sizeBytes: 20,
      uploadedAt: DateTime.utc(2026, 8, 5, 11),
      mediaId: 'm-$path',
    );

    test('reads empty before anything is written', () async {
      expect(await service.readSyncFolderRecords(), isEmpty);
    });

    test('round-trips, preserving the tombstone fields', () async {
      await service.writeSyncFolderRecords([
        record('a.jpg').copyWith(
          tombstonedAt: DateTime.utc(2026, 8, 5, 12),
          trashedAt: DateTime.utc(2026, 8, 5, 13),
          trashRelativePath: '.gallerynet-trash/a.jpg',
        ),
      ]);

      final records = await service.readSyncFolderRecords();

      expect(records.single.relativePath, 'a.jpg');
      expect(records.single.mediaId, 'm-a.jpg');
      expect(records.single.tombstonedAt, DateTime.utc(2026, 8, 5, 12));
      expect(records.single.trashedAt, DateTime.utc(2026, 8, 5, 13));
      expect(records.single.trashRelativePath, '.gallerynet-trash/a.jpg');
    });

    test('optional fields omitted on write come back null', () async {
      await service.writeSyncFolderRecords([record('a.jpg')]);

      final restored = (await service.readSyncFolderRecords()).single;

      expect(restored.tombstonedAt, isNull);
      expect(restored.trashedAt, isNull);
      expect(restored.trashRelativePath, isNull);
    });

    test('an empty stored string reads as an empty list', () async {
      await seedRaw('sync_folder_records', '');

      expect(await service.readSyncFolderRecords(), isEmpty);
    });
  });

  group('setup wizard flag', () {
    test('reads false before anything is written', () async {
      expect(await service.readSetupWizardCompleted(), isFalse);
    });

    test('round-trips both values', () async {
      await service.writeSetupWizardCompleted(true);
      expect(await service.readSetupWizardCompleted(), isTrue);

      await service.writeSetupWizardCompleted(false);
      expect(await service.readSetupWizardCompleted(), isFalse);
    });
  });
}
