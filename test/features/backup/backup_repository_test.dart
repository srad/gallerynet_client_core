import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gallerynet_client_core/core/models/bootstrap_data.dart';
import 'package:gallerynet_client_core/core/models/folder_entry.dart';
import 'package:gallerynet_client_core/core/models/library_stats.dart';
import 'package:gallerynet_client_core/core/network/api_client.dart';
import 'package:gallerynet_client_core/core/storage/preferences_service.dart';
import 'package:gallerynet_client_core/features/auth/domain/app_session.dart';
import 'package:gallerynet_client_core/features/backup/data/backup_repository.dart';
import 'package:gallerynet_client_core/features/backup/data/sync_folder_source.dart';
import 'package:gallerynet_client_core/features/backup/domain/backup_record.dart';
import 'package:gallerynet_client_core/features/backup/domain/backup_settings.dart';

void main() {
  test(
    'backup repository uploads only new or changed sync-folder files',
    () async {
      final tempDir = await Directory.systemTemp.createTemp(
        'gallerynet-sync-folder-test',
      );
      addTearDown(() async {
        if (await tempDir.exists()) {
          await tempDir.delete(recursive: true);
        }
      });

      final existingFile = File('${tempDir.path}/asset-one.jpg')
        ..writeAsStringSync('one');
      final changedFile = File('${tempDir.path}/asset-two.jpg')
        ..writeAsStringSync('two-updated');
      final ignoredFile = File('${tempDir.path}/notes.txt')
        ..writeAsStringSync('ignore');

      final existingStat = await existingFile.stat();
      final changedStat = await changedFile.stat();
      final ignoredStat = await ignoredFile.stat();

      final apiClient = _FakeApiClient(bootstrap: _bootstrap());
      final preferences = _InMemoryPreferencesService(
        syncFolderRecords: [
          BackupRecord(
            relativePath: 'asset-one.jpg',
            modifiedAt: existingStat.modified,
            sizeBytes: existingStat.size,
            uploadedAt: DateTime.parse('2026-04-19T10:05:00Z'),
          ),
        ],
      );
      final syncFolderSource = _FakeSyncFolderSource(
        directory: tempDir,
        entries: [
          SyncFolderEntry(
            sourceId: existingFile.path,
            relativePath: 'asset-one.jpg',
            modifiedAt: existingStat.modified,
            sizeBytes: existingStat.size,
          ),
          SyncFolderEntry(
            sourceId: changedFile.path,
            relativePath: 'asset-two.jpg',
            modifiedAt: changedStat.modified,
            sizeBytes: changedStat.size,
          ),
          SyncFolderEntry(
            sourceId: ignoredFile.path,
            relativePath: 'notes.txt',
            modifiedAt: ignoredStat.modified,
            sizeBytes: ignoredStat.size,
          ),
        ],
      );

      final repository = BackupRepository(
        apiClient: apiClient,
        preferencesService: preferences,
        syncFolderSource: syncFolderSource,
      );

      final result = await repository.backupNewAssets(_session);

      expect(apiClient.uploadedPaths, [changedFile.path]);
      expect(apiClient.uploadedFolderIds, isEmpty);
      expect(apiClient.getBootstrapCalls, 0);
      expect(apiClient.receivedClientAssetIds, ['asset-two.jpg']);
      expect(result.uploadedCount, 1);
      expect(result.skippedCount, 2);
      expect(result.folderName, 'Library');

      final settings = await preferences.readBackupSettings();
      expect(settings.lastUploadedCount, 1);
      expect(settings.lastSkippedCount, 2);

      final records = await preferences.readSyncFolderRecords();
      expect(
        records.map((record) => record.relativePath),
        containsAll(['asset-one.jpg', 'asset-two.jpg']),
      );
      expect(settings.storageBackendVersion, 1);
    },
  );

  test(
    'backup repository ignores old asset records and counts duplicate uploads',
    () async {
      final tempDir = await Directory.systemTemp.createTemp(
        'gallerynet-sync-folder-dup',
      );
      addTearDown(() async {
        if (await tempDir.exists()) {
          await tempDir.delete(recursive: true);
        }
      });

      final duplicateFile = File('${tempDir.path}/asset.jpg')
        ..writeAsStringSync('bytes');
      final stat = await duplicateFile.stat();

      final apiClient = _FakeApiClient.withDuplicates(
        bootstrap: _bootstrap(),
        duplicatePaths: {duplicateFile.path},
      );
      final preferences = _InMemoryPreferencesService();
      final syncFolderSource = _FakeSyncFolderSource(
        directory: tempDir,
        entries: [
          SyncFolderEntry(
            sourceId: duplicateFile.path,
            relativePath: 'asset.jpg',
            modifiedAt: stat.modified,
            sizeBytes: stat.size,
          ),
        ],
      );

      final repository = BackupRepository(
        apiClient: apiClient,
        preferencesService: preferences,
        syncFolderSource: syncFolderSource,
      );

      final result = await repository.backupNewAssets(_session);

      expect(apiClient.uploadedPaths, [duplicateFile.path]);
      expect(result.uploadedCount, 1);
      expect(result.duplicateCount, 1);
      expect(result.skippedCount, 0);

      final records = await preferences.readSyncFolderRecords();
      expect(records.single.relativePath, 'asset.jpg');
    },
  );

  test(
    'backup repository records imported files as already uploaded',
    () async {
      final tempDir = await Directory.systemTemp.createTemp(
        'gallerynet-sync-folder-imported',
      );
      addTearDown(() async {
        if (await tempDir.exists()) {
          await tempDir.delete(recursive: true);
        }
      });

      final sourceFile = File('${tempDir.path}/picked.jpg')
        ..writeAsStringSync('picked');
      final preferences = _InMemoryPreferencesService();
      final syncFolderSource = _FakeSyncFolderSource(
        directory: tempDir,
        entries: const [],
      );
      final repository = BackupRepository(
        apiClient: _FakeApiClient(bootstrap: _bootstrap()),
        preferencesService: preferences,
        syncFolderSource: syncFolderSource,
      );

      final imported = await repository.importUploadedFiles(
        mediaIdBySourcePath: {sourceFile.path: 'media-picked'},
      );

      final records = await preferences.readSyncFolderRecords();
      expect(imported.single.relativePath, 'picked.jpg');
      expect(records.single.relativePath, 'picked.jpg');
      expect(records.single.sizeBytes, 1);
      expect(records.single.mediaId, 'media-picked');
    },
  );

  test(
    'importUploadedFiles keeps each media id on its own file when one source is missing',
    () async {
      final tempDir = await Directory.systemTemp.createTemp(
        'gallerynet-sync-folder-imported-missing',
      );
      addTearDown(() async {
        if (await tempDir.exists()) {
          await tempDir.delete(recursive: true);
        }
      });

      final first = File('${tempDir.path}/first.jpg')..writeAsStringSync('1');
      final missingPath = '${tempDir.path}/missing.jpg';
      final last = File('${tempDir.path}/last.jpg')..writeAsStringSync('3');
      final preferences = _InMemoryPreferencesService();
      final repository = BackupRepository(
        apiClient: _FakeApiClient(bootstrap: _bootstrap()),
        preferencesService: preferences,
        syncFolderSource: _FakeSyncFolderSource(
          directory: tempDir,
          entries: const [],
        ),
      );

      final imported = await repository.importUploadedFiles(
        mediaIdBySourcePath: {
          first.path: 'media-first',
          missingPath: 'media-missing',
          last.path: 'media-last',
        },
      );

      expect(imported.map((entry) => entry.relativePath), [
        'first.jpg',
        'last.jpg',
      ]);
      final mediaIdByPath = {
        for (final record in await preferences.readSyncFolderRecords())
          record.relativePath: record.mediaId,
      };
      expect(mediaIdByPath, {
        'first.jpg': 'media-first',
        'last.jpg': 'media-last',
      });
    },
  );

  group('restoreMediaFromTrash on a record tombstoned in place', () {
    final uploadedAt = DateTime.parse('2026-04-19T12:00:00Z');
    final tombstonedAt = DateTime.parse('2026-04-20T12:00:00Z');
    BackupRecord tombstoned() => BackupRecord(
      relativePath: 'photo.jpg',
      modifiedAt: uploadedAt,
      sizeBytes: 10,
      uploadedAt: uploadedAt,
      mediaId: 'media-1',
      tombstonedAt: tombstonedAt,
    );

    Future<BackupRecord> restoreWithFileOnDisk(SyncFolderEntry entry) async {
      final preferences = _InMemoryPreferencesService(
        syncFolderRecords: [tombstoned()],
      );
      final repository = BackupRepository(
        apiClient: _FakeApiClient(bootstrap: _bootstrap()),
        preferencesService: preferences,
        syncFolderSource: _FakeSyncFolderSource(
          directory: Directory.systemTemp,
          entries: [entry],
        ),
      );
      await repository.restoreMediaFromTrash(['media-1']);
      return (await preferences.readSyncFolderRecords()).single;
    }

    test('clears the tombstone when the file is unchanged', () async {
      final record = await restoreWithFileOnDisk(
        SyncFolderEntry(
          sourceId: 'photo.jpg',
          relativePath: 'photo.jpg',
          modifiedAt: uploadedAt,
          sizeBytes: 10,
        ),
      );
      expect(record.tombstonedAt, isNull);
      expect(record.mediaId, 'media-1');
    });

    test('keeps the tombstone when the file changed since upload', () async {
      final record = await restoreWithFileOnDisk(
        SyncFolderEntry(
          sourceId: 'photo.jpg',
          relativePath: 'photo.jpg',
          modifiedAt: uploadedAt,
          sizeBytes: 11,
        ),
      );
      expect(record.tombstonedAt, tombstonedAt);
    });
  });

  test(
    'backup repository prunes records for files that no longer exist',
    () async {
      final tempDir = await Directory.systemTemp.createTemp(
        'gallerynet-sync-folder-prune',
      );
      addTearDown(() async {
        if (await tempDir.exists()) {
          await tempDir.delete(recursive: true);
        }
      });

      final keptFile = File('${tempDir.path}/kept.jpg')
        ..writeAsStringSync('kept');
      final keptStat = await keptFile.stat();

      final apiClient = _FakeApiClient(bootstrap: _bootstrap());
      final preferences = _InMemoryPreferencesService(
        syncFolderRecords: [
          BackupRecord(
            relativePath: 'kept.jpg',
            modifiedAt: keptStat.modified,
            sizeBytes: keptStat.size,
            uploadedAt: DateTime.parse('2026-04-19T10:05:00Z'),
          ),
          BackupRecord(
            relativePath: 'gone.jpg',
            modifiedAt: DateTime.parse('2026-04-01T10:00:00Z'),
            sizeBytes: 42,
            uploadedAt: DateTime.parse('2026-04-01T10:05:00Z'),
          ),
        ],
      );
      final syncFolderSource = _FakeSyncFolderSource(
        directory: tempDir,
        entries: [
          SyncFolderEntry(
            sourceId: keptFile.path,
            relativePath: 'kept.jpg',
            modifiedAt: keptStat.modified,
            sizeBytes: keptStat.size,
          ),
        ],
      );

      final repository = BackupRepository(
        apiClient: apiClient,
        preferencesService: preferences,
        syncFolderSource: syncFolderSource,
      );

      await repository.backupNewAssets(_session);

      final records = await preferences.readSyncFolderRecords();
      expect(records.map((r) => r.relativePath), ['kept.jpg']);
    },
  );

  test(
    'backup repository stages uploads and releases prepared files',
    () async {
      final tempDir = await Directory.systemTemp.createTemp(
        'gallerynet-sync-folder-stage',
      );
      addTearDown(() async {
        if (await tempDir.exists()) {
          await tempDir.delete(recursive: true);
        }
      });

      final sourceFile = File('${tempDir.path}/asset.jpg')
        ..writeAsStringSync('raw');
      final stagedDir = await Directory('${tempDir.path}/staged').create();
      final stagedFile = File('${stagedDir.path}/asset.jpg')
        ..writeAsStringSync('prepared');
      final sourceStat = await sourceFile.stat();

      final apiClient = _FakeApiClient(bootstrap: _bootstrap());
      final preferences = _InMemoryPreferencesService();
      final syncFolderSource = _FakeSyncFolderSource(
        directory: tempDir,
        preparedPathsBySourceId: {sourceFile.path: stagedFile.path},
        entries: [
          SyncFolderEntry(
            sourceId: sourceFile.path,
            relativePath: 'asset.jpg',
            modifiedAt: sourceStat.modified,
            sizeBytes: sourceStat.size,
          ),
        ],
      );

      final repository = BackupRepository(
        apiClient: apiClient,
        preferencesService: preferences,
        syncFolderSource: syncFolderSource,
      );

      await repository.backupNewAssets(_session);

      expect(apiClient.uploadedPaths, [stagedFile.path]);
      expect(syncFolderSource.releasedPreparedPaths, [stagedFile.path]);
    },
  );

  test('backup repository releases staged files when upload throws', () async {
    final tempDir = await Directory.systemTemp.createTemp(
      'gallerynet-sync-folder-stage-throw',
    );
    addTearDown(() async {
      if (await tempDir.exists()) {
        await tempDir.delete(recursive: true);
      }
    });

    final sourceFile = File('${tempDir.path}/asset.jpg')
      ..writeAsStringSync('raw');
    final stagedDir = await Directory('${tempDir.path}/staged').create();
    final stagedFile = File('${stagedDir.path}/asset.jpg')
      ..writeAsStringSync('prepared');
    final sourceStat = await sourceFile.stat();

    final apiClient = _FakeApiClient.throwing(bootstrap: _bootstrap());
    final preferences = _InMemoryPreferencesService();
    final syncFolderSource = _FakeSyncFolderSource(
      directory: tempDir,
      preparedPathsBySourceId: {sourceFile.path: stagedFile.path},
      entries: [
        SyncFolderEntry(
          sourceId: sourceFile.path,
          relativePath: 'asset.jpg',
          modifiedAt: sourceStat.modified,
          sizeBytes: sourceStat.size,
        ),
      ],
    );

    final repository = BackupRepository(
      apiClient: apiClient,
      preferencesService: preferences,
      syncFolderSource: syncFolderSource,
    );

    await expectLater(
      repository.backupNewAssets(_session),
      throwsA(isA<Exception>()),
    );

    expect(syncFolderSource.releasedPreparedPaths, [stagedFile.path]);
  });

  test('initializeStorage preserves records whose size has changed', () async {
    final tempDir = await Directory.systemTemp.createTemp(
      'gallerynet-sync-folder-migrate-size',
    );
    addTearDown(() async {
      if (await tempDir.exists()) {
        await tempDir.delete(recursive: true);
      }
    });

    final resizedFile = File('${tempDir.path}/asset.jpg')
      ..writeAsStringSync('now-larger');
    final resizedStat = await resizedFile.stat();

    final preferences = _InMemoryPreferencesService(
      syncFolderRecords: [
        BackupRecord(
          relativePath: 'asset.jpg',
          modifiedAt: DateTime.parse('2026-04-01T10:00:00Z'),
          sizeBytes: resizedStat.size - 5,
          uploadedAt: DateTime.parse('2026-04-01T10:05:00Z'),
        ),
      ],
    );
    final syncFolderSource = _FakeSyncFolderSource(
      directory: tempDir,
      migrateLegacyFolderResult: true,
      entries: [
        SyncFolderEntry(
          sourceId: resizedFile.path,
          relativePath: 'asset.jpg',
          modifiedAt: resizedStat.modified,
          sizeBytes: resizedStat.size,
        ),
      ],
    );

    final repository = BackupRepository(
      apiClient: _FakeApiClient(bootstrap: _bootstrap()),
      preferencesService: preferences,
      syncFolderSource: syncFolderSource,
    );

    final settings = await repository.initializeStorage();

    expect(settings.storageBackendVersion, 1);
    final records = await preferences.readSyncFolderRecords();
    expect(records.single.relativePath, 'asset.jpg');
    expect(records.single.sizeBytes, resizedStat.size - 5);
  });

  test(
    'initializeStorage migrates records to the current shared entries',
    () async {
      final tempDir = await Directory.systemTemp.createTemp(
        'gallerynet-sync-folder-migrate',
      );
      addTearDown(() async {
        if (await tempDir.exists()) {
          await tempDir.delete(recursive: true);
        }
      });

      final migratedFile = File('${tempDir.path}/asset.jpg')
        ..writeAsStringSync('migrated');
      final migratedStat = await migratedFile.stat();

      final preferences = _InMemoryPreferencesService(
        syncFolderRecords: [
          BackupRecord(
            relativePath: 'asset.jpg',
            modifiedAt: DateTime.parse('2026-04-01T10:00:00Z'),
            sizeBytes: migratedStat.size,
            uploadedAt: DateTime.parse('2026-04-01T10:05:00Z'),
          ),
          BackupRecord(
            relativePath: 'changed.jpg',
            modifiedAt: DateTime.parse('2026-04-01T10:00:00Z'),
            sizeBytes: 10,
            uploadedAt: DateTime.parse('2026-04-01T10:05:00Z'),
          ),
        ],
      );
      final syncFolderSource = _FakeSyncFolderSource(
        directory: tempDir,
        migrateLegacyFolderResult: true,
        entries: [
          SyncFolderEntry(
            sourceId: migratedFile.path,
            relativePath: 'asset.jpg',
            modifiedAt: migratedStat.modified,
            sizeBytes: migratedStat.size,
          ),
        ],
      );

      final repository = BackupRepository(
        apiClient: _FakeApiClient(bootstrap: _bootstrap()),
        preferencesService: preferences,
        syncFolderSource: syncFolderSource,
      );

      final settings = await repository.initializeStorage();

      expect(syncFolderSource.migrateCalled, isTrue);
      expect(settings.storageBackendVersion, 1);
      final records = await preferences.readSyncFolderRecords();
      expect(records.map((record) => record.relativePath), ['asset.jpg']);
      expect(records.single.modifiedAt, migratedStat.modified);
    },
  );

  test(
    'backup repository checkpoints records after every batch of uploads',
    () async {
      final tempDir = await Directory.systemTemp.createTemp(
        'gallerynet-sync-folder-checkpoint',
      );
      addTearDown(() async {
        if (await tempDir.exists()) {
          await tempDir.delete(recursive: true);
        }
      });

      final entries = <SyncFolderEntry>[];
      for (var i = 0; i < 11; i++) {
        final file = File('${tempDir.path}/asset-$i.jpg')
          ..writeAsStringSync('contents-$i');
        final stat = await file.stat();
        entries.add(
          SyncFolderEntry(
            sourceId: file.path,
            relativePath: 'asset-$i.jpg',
            modifiedAt: stat.modified,
            sizeBytes: stat.size,
          ),
        );
      }

      final apiClient = _FakeApiClient.throwAfter(
        bootstrap: _bootstrap(),
        successCount: 10,
      );
      final preferences = _InMemoryPreferencesService();
      final syncFolderSource = _FakeSyncFolderSource(
        directory: tempDir,
        entries: entries,
      );

      final repository = BackupRepository(
        apiClient: apiClient,
        preferencesService: preferences,
        syncFolderSource: syncFolderSource,
      );

      await expectLater(
        repository.backupNewAssets(_session),
        throwsA(isA<Exception>()),
      );

      final records = await preferences.readSyncFolderRecords();
      expect(records.length, 10);
      expect(records.map((r) => r.relativePath).toSet(), {
        for (var i = 0; i < 10; i++) 'asset-$i.jpg',
      });
    },
  );

  test(
    'backup repository uploads directly to the Library across runs',
    () async {
      final tempDir = await Directory.systemTemp.createTemp(
        'gallerynet-sync-folder-library',
      );
      addTearDown(() async {
        if (await tempDir.exists()) {
          await tempDir.delete(recursive: true);
        }
      });

      final file = File('${tempDir.path}/asset.jpg')
        ..writeAsStringSync('bytes');
      final stat = await file.stat();

      final apiClient = _FakeApiClient(bootstrap: _bootstrap());
      final preferences = _InMemoryPreferencesService();
      final syncFolderSource = _FakeSyncFolderSource(
        directory: tempDir,
        entries: [
          SyncFolderEntry(
            sourceId: file.path,
            relativePath: 'asset.jpg',
            modifiedAt: stat.modified,
            sizeBytes: stat.size,
          ),
        ],
      );

      final repository = BackupRepository(
        apiClient: apiClient,
        preferencesService: preferences,
        syncFolderSource: syncFolderSource,
      );

      await repository.backupNewAssets(_session);
      expect(apiClient.getBootstrapCalls, 0);
      expect(apiClient.uploadedFolderIds, isEmpty);

      await repository.backupNewAssets(_session);
      expect(apiClient.getBootstrapCalls, 0);
      expect(apiClient.uploadedFolderIds, isEmpty);
    },
  );

  test(
    'reconcileDisposedMedia removes unchanged sync-folder files by media id',
    () async {
      final tempDir = await Directory.systemTemp.createTemp(
        'gallerynet-sync-folder-disposed',
      );
      addTearDown(() async {
        if (await tempDir.exists()) {
          await tempDir.delete(recursive: true);
        }
      });

      final file = File('${tempDir.path}/asset.jpg')
        ..writeAsStringSync('bytes');
      final stat = await file.stat();
      final entry = SyncFolderEntry(
        sourceId: file.path,
        relativePath: 'asset.jpg',
        modifiedAt: stat.modified,
        sizeBytes: stat.size,
      );
      final preferences = _InMemoryPreferencesService(
        syncFolderRecords: [
          BackupRecord(
            relativePath: 'asset.jpg',
            modifiedAt: stat.modified,
            sizeBytes: stat.size,
            uploadedAt: DateTime.parse('2026-04-19T10:05:00Z'),
            mediaId: 'media-1',
          ),
        ],
      );
      final syncFolderSource = _FakeSyncFolderSource(
        directory: tempDir,
        entries: [entry],
      );
      final repository = BackupRepository(
        apiClient: _FakeApiClient(bootstrap: _bootstrap()),
        preferencesService: preferences,
        syncFolderSource: syncFolderSource,
      );

      await repository.reconcileDisposedMedia(['media-1']);

      expect(syncFolderSource.removedEntries, [entry]);
      expect(await preferences.readSyncFolderRecords(), isEmpty);
    },
  );

  test(
    'moveMediaToTrash hides unchanged sync-folder files and skips backup',
    () async {
      final tempDir = await Directory.systemTemp.createTemp(
        'gallerynet-sync-folder-trash',
      );
      addTearDown(() async {
        if (await tempDir.exists()) {
          await tempDir.delete(recursive: true);
        }
      });

      final file = File('${tempDir.path}/asset.jpg')
        ..writeAsStringSync('bytes');
      final stat = await file.stat();
      final entry = SyncFolderEntry(
        sourceId: file.path,
        relativePath: 'asset.jpg',
        modifiedAt: stat.modified,
        sizeBytes: stat.size,
      );
      final apiClient = _FakeApiClient(bootstrap: _bootstrap());
      final preferences = _InMemoryPreferencesService(
        syncFolderRecords: [
          BackupRecord(
            relativePath: 'asset.jpg',
            modifiedAt: stat.modified,
            sizeBytes: stat.size,
            uploadedAt: DateTime.parse('2026-04-19T10:05:00Z'),
            mediaId: 'media-1',
          ),
        ],
      );
      final syncFolderSource = _FakeSyncFolderSource(
        directory: tempDir,
        entries: [entry],
      );
      final repository = BackupRepository(
        apiClient: apiClient,
        preferencesService: preferences,
        syncFolderSource: syncFolderSource,
      );

      await repository.moveMediaToTrash(['media-1']);
      await repository.backupNewAssets(_session);

      expect(syncFolderSource.movedToTrash, [entry]);
      expect(apiClient.uploadedPaths, isEmpty);
      final records = await preferences.readSyncFolderRecords();
      expect(records.single.trashedAt, isNotNull);
      expect(records.single.trashRelativePath, '.gallerynet-trash/asset.jpg');
    },
  );

  group('upload answered as a duplicate of a trashed item', () {
    Future<
      ({
        _FakeApiClient apiClient,
        _InMemoryPreferencesService preferences,
        _FakeSyncFolderSource source,
        BackupRepository repository,
        SyncFolderEntry entry,
      })
    >
    arrange({required bool moveFails}) async {
      final tempDir = await Directory.systemTemp.createTemp(
        'gallerynet-sync-folder-trashed-dup',
      );
      addTearDown(() async {
        if (await tempDir.exists()) {
          await tempDir.delete(recursive: true);
        }
      });
      final file = File('${tempDir.path}/asset.jpg')
        ..writeAsStringSync('bytes');
      final stat = await file.stat();
      final entry = SyncFolderEntry(
        sourceId: file.path,
        relativePath: 'asset.jpg',
        modifiedAt: stat.modified,
        sizeBytes: stat.size,
      );
      final apiClient = _FakeApiClient.withDuplicates(
        bootstrap: _bootstrap(),
        duplicatePaths: const {},
        trashedPaths: {file.path},
      );
      final preferences = _InMemoryPreferencesService();
      final source = _FakeSyncFolderSource(
        directory: tempDir,
        entries: [entry],
        moveToHiddenTrashFails: moveFails,
      );
      final repository = BackupRepository(
        apiClient: apiClient,
        preferencesService: preferences,
        syncFolderSource: source,
      );
      return (
        apiClient: apiClient,
        preferences: preferences,
        source: source,
        repository: repository,
        entry: entry,
      );
    }

    test(
      'moves the file to the hidden trash and does not re-upload it',
      () async {
        final f = await arrange(moveFails: false);

        final result = await f.repository.backupNewAssets(_session);
        await f.repository.backupNewAssets(_session);

        expect(result.duplicateCount, 1);
        expect(f.apiClient.uploadCalls, 1);
        expect(f.source.movedToTrash, [f.entry]);
        final record = (await f.preferences.readSyncFolderRecords()).single;
        expect(record.mediaId, 'media-1');
        expect(record.trashedAt, isNotNull);
        expect(record.trashRelativePath, '.gallerynet-trash/asset.jpg');
      },
    );

    test('a later server restore brings the file back', () async {
      final f = await arrange(moveFails: false);

      await f.repository.backupNewAssets(_session);
      await f.repository.restoreMediaFromTrash(['media-1']);

      expect(f.source.restoredFromTrash, ['.gallerynet-trash/asset.jpg']);
      expect(f.source.entries.map((entry) => entry.relativePath), [
        'asset.jpg',
      ]);
      final record = (await f.preferences.readSyncFolderRecords()).single;
      expect(record.trashedAt, isNull);
    });

    test('tombstones the record when the file cannot be moved', () async {
      final f = await arrange(moveFails: true);

      await f.repository.backupNewAssets(_session);
      await f.repository.backupNewAssets(_session);

      expect(f.apiClient.uploadCalls, 1);
      final record = (await f.preferences.readSyncFolderRecords()).single;
      expect(record.trashedAt, isNull);
      expect(record.tombstonedAt, isNotNull);
    });
  });

  test('a sub-second mtime difference does not re-upload the file', () async {
    // The filesystem reports 19:38:58.022; MediaStore reports whole seconds, so
    // the Android bridge hands back 19:38:58.000 for the very same file. An
    // exact comparison made every file look modified, and the whole sync folder
    // re-uploaded on every run — which is how trashed media came back one by
    // one as duplicates.
    final tempDir = await Directory.systemTemp.createTemp(
      'gallerynet-sync-folder-mtime',
    );
    addTearDown(() async {
      if (await tempDir.exists()) {
        await tempDir.delete(recursive: true);
      }
    });

    final recordedAt = DateTime.parse('2026-07-26T19:38:58.022Z');
    final listedAt = DateTime.parse('2026-07-26T19:38:58.000Z');
    final apiClient = _FakeApiClient(bootstrap: _bootstrap());
    final preferences = _InMemoryPreferencesService(
      // Already migrated: _rewriteSyncFolderRecords adopts the listed mtime on a
      // storage-backend bump, which would decide this test instead of the
      // comparison under test.
      backupSettings: BackupSettings.defaults.copyWith(
        storageBackendVersion: 1,
      ),
      syncFolderRecords: [
        BackupRecord(
          relativePath: 'asset.jpg',
          modifiedAt: recordedAt,
          sizeBytes: 5,
          uploadedAt: DateTime.parse('2026-07-26T19:46:44Z'),
          mediaId: 'media-1',
        ),
      ],
    );
    final repository = BackupRepository(
      apiClient: apiClient,
      preferencesService: preferences,
      syncFolderSource: _FakeSyncFolderSource(
        directory: tempDir,
        entries: [
          SyncFolderEntry(
            sourceId: '${tempDir.path}/asset.jpg',
            relativePath: 'asset.jpg',
            modifiedAt: listedAt,
            sizeBytes: 5,
          ),
        ],
      ),
    );

    final result = await repository.backupNewAssets(_session);

    expect(apiClient.uploadedPaths, isEmpty);
    expect(result.uploadedCount, 0);
    expect(result.skippedCount, 1);
  });

  test('a real edit still re-uploads the file', () async {
    final tempDir = await Directory.systemTemp.createTemp(
      'gallerynet-sync-folder-edited',
    );
    addTearDown(() async {
      if (await tempDir.exists()) {
        await tempDir.delete(recursive: true);
      }
    });
    final file = File('${tempDir.path}/asset.jpg')..writeAsStringSync('bytes');

    final apiClient = _FakeApiClient(bootstrap: _bootstrap());
    final preferences = _InMemoryPreferencesService(
      backupSettings: BackupSettings.defaults.copyWith(
        storageBackendVersion: 1,
      ),
      syncFolderRecords: [
        BackupRecord(
          relativePath: 'asset.jpg',
          modifiedAt: DateTime.parse('2026-07-26T19:38:58.022Z'),
          sizeBytes: 5,
          uploadedAt: DateTime.parse('2026-07-26T19:46:44Z'),
          mediaId: 'media-1',
        ),
      ],
    );
    final repository = BackupRepository(
      apiClient: apiClient,
      preferencesService: preferences,
      syncFolderSource: _FakeSyncFolderSource(
        directory: tempDir,
        entries: [
          SyncFolderEntry(
            sourceId: file.path,
            relativePath: 'asset.jpg',
            // A minute later — a genuine edit, not a precision artefact.
            modifiedAt: DateTime.parse('2026-07-26T19:39:58.000Z'),
            sizeBytes: 5,
          ),
        ],
      ),
    );

    final result = await repository.backupNewAssets(_session);

    expect(result.uploadedCount, 1);
  });

  test('files inside the hidden trash are never uploaded', () async {
    // A source that leaks a hidden-trash path — the Android shared bridge's disk
    // walk did exactly this — must not cause the file to be uploaded as if it
    // were new content. That is how trashed media came back as duplicates, one
    // at a time, each carrying an offline badge.
    final tempDir = await Directory.systemTemp.createTemp(
      'gallerynet-sync-folder-hidden',
    );
    addTearDown(() async {
      if (await tempDir.exists()) {
        await tempDir.delete(recursive: true);
      }
    });

    final hidden = SyncFolderEntry(
      sourceId: '${tempDir.path}/.gallerynet-trash/asset.jpg',
      relativePath: '.gallerynet-trash/asset.jpg',
      modifiedAt: DateTime.parse('2026-04-19T10:00:00Z'),
      sizeBytes: 5,
    );
    final quarantined = SyncFolderEntry(
      sourceId: '${tempDir.path}/.gallerynet-conflicts/other.jpg',
      relativePath: '.gallerynet-conflicts/other.jpg',
      modifiedAt: DateTime.parse('2026-04-19T10:00:00Z'),
      sizeBytes: 5,
    );
    final apiClient = _FakeApiClient(bootstrap: _bootstrap());
    final preferences = _InMemoryPreferencesService();
    final repository = BackupRepository(
      apiClient: apiClient,
      preferencesService: preferences,
      syncFolderSource: _FakeSyncFolderSource(
        directory: tempDir,
        entries: [hidden, quarantined],
      ),
    );

    final result = await repository.backupNewAssets(_session);

    expect(apiClient.uploadedPaths, isEmpty);
    expect(result.uploadedCount, 0);
    expect(await preferences.readSyncFolderRecords(), isEmpty);
  });

  test(
    'restoreMediaFromTrash returns hidden files to visible sync folder',
    () async {
      final tempDir = await Directory.systemTemp.createTemp(
        'gallerynet-sync-folder-restore',
      );
      addTearDown(() async {
        if (await tempDir.exists()) {
          await tempDir.delete(recursive: true);
        }
      });

      final hiddenEntry = SyncFolderEntry(
        sourceId: '${tempDir.path}/.gallerynet-trash/asset.jpg',
        relativePath: '.gallerynet-trash/asset.jpg',
        modifiedAt: DateTime.parse('2026-04-19T10:00:00Z'),
        sizeBytes: 5,
      );
      final preferences = _InMemoryPreferencesService(
        syncFolderRecords: [
          BackupRecord(
            relativePath: 'asset.jpg',
            modifiedAt: hiddenEntry.modifiedAt,
            sizeBytes: hiddenEntry.sizeBytes,
            uploadedAt: DateTime.parse('2026-04-19T10:05:00Z'),
            mediaId: 'media-1',
            trashedAt: DateTime.parse('2026-04-20T10:00:00Z'),
            trashRelativePath: '.gallerynet-trash/asset.jpg',
          ),
        ],
      );
      final syncFolderSource = _FakeSyncFolderSource(
        directory: tempDir,
        entries: const [],
        hiddenEntries: {'.gallerynet-trash/asset.jpg': hiddenEntry},
      );
      final repository = BackupRepository(
        apiClient: _FakeApiClient(bootstrap: _bootstrap()),
        preferencesService: preferences,
        syncFolderSource: syncFolderSource,
      );

      await repository.restoreMediaFromTrash(['media-1']);

      expect(syncFolderSource.restoredFromTrash, [
        '.gallerynet-trash/asset.jpg',
      ]);
      expect(syncFolderSource.entries.map((entry) => entry.relativePath), [
        'asset.jpg',
      ]);
      final records = await preferences.readSyncFolderRecords();
      expect(records.single.trashedAt, isNull);
      expect(records.single.trashRelativePath, isNull);
    },
  );

  test(
    'reconcileDisposedMedia removes hidden trashed files and records',
    () async {
      final tempDir = await Directory.systemTemp.createTemp(
        'gallerynet-sync-folder-hidden-dispose',
      );
      addTearDown(() async {
        if (await tempDir.exists()) {
          await tempDir.delete(recursive: true);
        }
      });

      final hiddenEntry = SyncFolderEntry(
        sourceId: '${tempDir.path}/.gallerynet-trash/asset.jpg',
        relativePath: '.gallerynet-trash/asset.jpg',
        modifiedAt: DateTime.parse('2026-04-19T10:00:00Z'),
        sizeBytes: 5,
      );
      final preferences = _InMemoryPreferencesService(
        syncFolderRecords: [
          BackupRecord(
            relativePath: 'asset.jpg',
            modifiedAt: hiddenEntry.modifiedAt,
            sizeBytes: hiddenEntry.sizeBytes,
            uploadedAt: DateTime.parse('2026-04-19T10:05:00Z'),
            mediaId: 'media-1',
            trashedAt: DateTime.parse('2026-04-20T10:00:00Z'),
            trashRelativePath: '.gallerynet-trash/asset.jpg',
          ),
        ],
      );
      final syncFolderSource = _FakeSyncFolderSource(
        directory: tempDir,
        entries: const [],
        hiddenEntries: {'.gallerynet-trash/asset.jpg': hiddenEntry},
      );
      final repository = BackupRepository(
        apiClient: _FakeApiClient(bootstrap: _bootstrap()),
        preferencesService: preferences,
        syncFolderSource: syncFolderSource,
      );

      await repository.reconcileDisposedMedia(['media-1']);

      expect(syncFolderSource.removedHiddenTrash, [
        '.gallerynet-trash/asset.jpg',
      ]);
      expect(await preferences.readSyncFolderRecords(), isEmpty);
    },
  );

  test(
    'reconcileDisposedMedia tombstones unchanged files that cannot be removed',
    () async {
      final tempDir = await Directory.systemTemp.createTemp(
        'gallerynet-sync-folder-tombstone',
      );
      addTearDown(() async {
        if (await tempDir.exists()) {
          await tempDir.delete(recursive: true);
        }
      });

      final file = File('${tempDir.path}/asset.jpg')
        ..writeAsStringSync('bytes');
      final stat = await file.stat();
      final entry = SyncFolderEntry(
        sourceId: file.path,
        relativePath: 'asset.jpg',
        modifiedAt: stat.modified,
        sizeBytes: stat.size,
      );
      final apiClient = _FakeApiClient(bootstrap: _bootstrap());
      final preferences = _InMemoryPreferencesService(
        syncFolderRecords: [
          BackupRecord(
            relativePath: 'asset.jpg',
            modifiedAt: stat.modified,
            sizeBytes: stat.size,
            uploadedAt: DateTime.parse('2026-04-19T10:05:00Z'),
            mediaId: 'media-1',
          ),
        ],
      );
      final syncFolderSource = _FakeSyncFolderSource(
        directory: tempDir,
        entries: [entry],
        removeOrQuarantineResult: false,
      );
      final repository = BackupRepository(
        apiClient: apiClient,
        preferencesService: preferences,
        syncFolderSource: syncFolderSource,
      );

      await repository.reconcileDisposedMedia(['media-1']);
      await repository.backupNewAssets(_session);

      final records = await preferences.readSyncFolderRecords();
      expect(records.single.tombstonedAt, isNotNull);
      expect(apiClient.uploadedPaths, isEmpty);
    },
  );

  group('by-hash lookup before upload', () {
    Future<
      ({
        _FakeApiClient apiClient,
        _InMemoryPreferencesService preferences,
        _FakeSyncFolderSource source,
        File file,
        SyncFolderEntry entry,
      })
    >
    arrange({
      String relativePath = 'asset.jpg',
      List<BackupRecord> records = const [],
    }) async {
      final tempDir = await Directory.systemTemp.createTemp(
        'gallerynet-sync-folder-by-hash',
      );
      addTearDown(() async {
        if (await tempDir.exists()) {
          await tempDir.delete(recursive: true);
        }
      });
      final file = File('${tempDir.path}/$relativePath')
        ..writeAsStringSync('bytes');
      final stat = await file.stat();
      final entry = SyncFolderEntry(
        sourceId: file.path,
        relativePath: relativePath,
        modifiedAt: stat.modified,
        sizeBytes: stat.size,
      );
      return (
        apiClient: _FakeApiClient(bootstrap: _bootstrap()),
        preferences: _InMemoryPreferencesService(syncFolderRecords: records),
        source: _FakeSyncFolderSource(directory: tempDir, entries: [entry]),
        file: file,
        entry: entry,
      );
    }

    BackupRepository repositoryFor(
      ({
        _FakeApiClient apiClient,
        _InMemoryPreferencesService preferences,
        _FakeSyncFolderSource source,
        File file,
        SyncFolderEntry entry,
      })
      f, {
      Future<String> Function(String path) contentHasher = sha256OfFile,
    }) => BackupRepository(
      apiClient: f.apiClient,
      preferencesService: f.preferences,
      syncFolderSource: f.source,
      contentHasher: contentHasher,
    );

    test('sha256OfFile is the lowercase hex SHA-256 of the bytes', () async {
      final tempDir = await Directory.systemTemp.createTemp('gallerynet-sha');
      addTearDown(() => tempDir.delete(recursive: true));
      final file = File('${tempDir.path}/abc')..writeAsStringSync('abc');

      expect(
        await sha256OfFile(file.path),
        'ba7816bf8f01cfea414140de5dae2223b00361a396177a9cb410ff61f20015ad',
      );
    });

    test('a known hash skips the upload and records the server id', () async {
      final f = await arrange();
      final hash = await sha256OfFile(f.file.path);
      f.apiClient.knownHashes[hash] = const UploadResult(
        mediaId: 'media-known',
        duplicate: true,
      );

      final result = await repositoryFor(f).backupNewAssets(_session);

      expect(f.apiClient.lookedUpHashes, [hash]);
      expect(f.apiClient.uploadCalls, 0);
      expect(result.uploadedCount, 1);
      expect(result.duplicateCount, 1);
      final record = (await f.preferences.readSyncFolderRecords()).single;
      expect(record.relativePath, 'asset.jpg');
      expect(record.mediaId, 'media-known');
      expect(record.trashedAt, isNull);
    });

    test('a known hash of a trashed item goes to the hidden trash', () async {
      final f = await arrange();
      f.apiClient.knownHashes[await sha256OfFile(
        f.file.path,
      )] = const UploadResult(
        mediaId: 'media-trashed',
        duplicate: true,
        trashed: true,
      );

      await repositoryFor(f).backupNewAssets(_session);

      expect(f.apiClient.uploadCalls, 0);
      expect(f.source.movedToTrash, [f.entry]);
      final record = (await f.preferences.readSyncFolderRecords()).single;
      expect(record.mediaId, 'media-trashed');
      expect(record.trashedAt, isNotNull);
    });

    test('an unknown hash uploads', () async {
      final f = await arrange();

      await repositoryFor(f).backupNewAssets(_session);

      expect(f.apiClient.lookedUpHashes, hasLength(1));
      expect(f.apiClient.uploadedPaths, [f.file.path]);
    });

    test('a failed lookup falls back to the upload', () async {
      final f = await arrange();
      f.apiClient.throwOnLookup = true;

      await repositoryFor(f).backupNewAssets(_session);

      expect(f.apiClient.uploadedPaths, [f.file.path]);
    });

    test('a failed hash falls back to the upload without a lookup', () async {
      final f = await arrange();

      await repositoryFor(
        f,
        contentHasher: (_) async => throw const FileSystemException('locked'),
      ).backupNewAssets(_session);

      expect(f.apiClient.lookedUpHashes, isEmpty);
      expect(f.apiClient.uploadedPaths, [f.file.path]);
    });

    test('a renamed file is not uploaded again', () async {
      // The old path's record exists, the file now lives under a new name.
      final f = await arrange(
        relativePath: 'renamed.jpg',
        records: [
          BackupRecord(
            relativePath: 'original.jpg',
            modifiedAt: DateTime.parse('2026-12-01T10:00:00Z'),
            sizeBytes: 5,
            uploadedAt: DateTime.parse('2026-12-01T10:05:00Z'),
            mediaId: 'media-original',
          ),
        ],
      );
      f.apiClient.knownHashes[await sha256OfFile(f.file.path)] =
          const UploadResult(mediaId: 'media-original', duplicate: true);

      await repositoryFor(f).backupNewAssets(_session);

      expect(f.apiClient.uploadCalls, 0);
      final record = (await f.preferences.readSyncFolderRecords()).single;
      expect(record.relativePath, 'renamed.jpg');
      expect(record.mediaId, 'media-original');
    });
  });
}

const _session = AppSession(
  baseUrl: 'https://gallery.example.com',
  token: 'device-token',
  userId: 'user-1',
  deviceName: 'Pixel Test',
  deviceUuid: '11111111-2222-3333-4444-555555555555',
);

BootstrapData _bootstrap() {
  return BootstrapData(
    serverVersion: '0.3.1',
    syncCursor: 10,
    folders: const [],
    stats: const LibraryStats(
      totalFiles: 0,
      totalImages: 0,
      totalVideos: 0,
      favoriteFiles: 0,
      trashFiles: 0,
      totalSizeBytes: 0,
    ),
    wifiOnlyBackgroundUploads: true,
    wifiOnlyOfflineDownloads: true,
  );
}

class _FakeApiClient extends ApiClient {
  _FakeApiClient({required BootstrapData bootstrap})
    : _bootstrap = bootstrap,
      duplicatePaths = const {},
      trashedPaths = const {},
      _throwOnUpload = false,
      _throwAfterUploads = null;

  _FakeApiClient.withDuplicates({
    required BootstrapData bootstrap,
    required this.duplicatePaths,
    this.trashedPaths = const {},
  }) : _bootstrap = bootstrap,
       _throwOnUpload = false,
       _throwAfterUploads = null;

  _FakeApiClient.throwing({required BootstrapData bootstrap})
    : _bootstrap = bootstrap,
      duplicatePaths = const {},
      trashedPaths = const {},
      _throwOnUpload = true,
      _throwAfterUploads = null;

  _FakeApiClient.throwAfter({
    required BootstrapData bootstrap,
    required int successCount,
  }) : _bootstrap = bootstrap,
       duplicatePaths = const {},
       trashedPaths = const {},
       _throwOnUpload = false,
       _throwAfterUploads = successCount;

  final BootstrapData _bootstrap;
  final Set<String> duplicatePaths;

  /// Paths the fake server answers as a duplicate of a trashed item.
  final Set<String> trashedPaths;
  final bool _throwOnUpload;
  final int? _throwAfterUploads;
  final List<String> uploadedPaths = [];
  final List<String> uploadedFolderIds = [];
  final List<String> receivedClientAssetIds = [];
  int getBootstrapCalls = 0;
  int uploadCalls = 0;

  /// Hashes the fake server already has; every other hash is a miss.
  final Map<String, UploadResult> knownHashes = {};
  bool throwOnLookup = false;
  final List<String> lookedUpHashes = [];

  @override
  Future<UploadResult?> findMediaByHash(
    AppSession session, {
    required String sha256,
    CancelToken? cancelToken,
  }) async {
    lookedUpHashes.add(sha256);
    if (throwOnLookup) {
      throw Exception('simulated lookup failure');
    }
    return knownHashes[sha256];
  }

  @override
  Future<BootstrapData> getBootstrap(AppSession session) async {
    getBootstrapCalls++;
    return _bootstrap;
  }

  @override
  Future<FolderEntry> createFolder(
    AppSession session, {
    required String name,
  }) async {
    throw StateError('backup sync should not create server folders');
  }

  @override
  Future<List<UploadResult>> uploadFiles(
    AppSession session,
    List<String> filePaths, {
    String? folderId,
    List<String>? clientAssetIds,
    void Function(int completed, int total, String fileName)? onFileComplete,
    void Function(int sentBytes, int totalBytes, String fileName)?
    onSendProgress,
    CancelToken? cancelToken,
  }) async {
    uploadCalls++;
    if (folderId != null) {
      uploadedFolderIds.add(folderId);
    }
    if (_throwAfterUploads != null && uploadCalls > _throwAfterUploads) {
      throw Exception('simulated upload failure after $_throwAfterUploads');
    }
    uploadedPaths.addAll(filePaths);
    if (clientAssetIds != null) {
      receivedClientAssetIds.addAll(clientAssetIds);
    }
    if (_throwOnUpload) {
      throw Exception('simulated upload failure');
    }
    return [
      for (var i = 0; i < filePaths.length; i++)
        UploadResult(
          mediaId: 'media-${i + 1}',
          duplicate:
              duplicatePaths.contains(filePaths[i]) ||
              trashedPaths.contains(filePaths[i]),
          trashed: trashedPaths.contains(filePaths[i]),
        ),
    ];
  }
}

class _InMemoryPreferencesService extends PreferencesService {
  _InMemoryPreferencesService({
    BackupSettings backupSettings = BackupSettings.defaults,
    List<BackupRecord> syncFolderRecords = const [],
  }) : _backupSettings = backupSettings,
       _syncFolderRecords = List.of(syncFolderRecords);

  BackupSettings _backupSettings;
  final List<BackupRecord> _syncFolderRecords;

  @override
  Future<BackupSettings> readBackupSettings() async => _backupSettings;

  @override
  Future<void> writeBackupSettings(BackupSettings settings) async {
    _backupSettings = settings;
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
}

class _FakeSyncFolderSource extends SyncFolderSource {
  _FakeSyncFolderSource({
    required this.directory,
    required List<SyncFolderEntry> entries,
    Map<String, SyncFolderEntry> hiddenEntries = const {},
    this.preparedPathsBySourceId = const {},
    this.migrateLegacyFolderResult = false,
    this.removeOrQuarantineResult = true,
    this.moveToHiddenTrashFails = false,
  }) : entries = List.of(entries),
       hiddenEntries = Map.of(hiddenEntries);

  final Directory directory;
  final List<SyncFolderEntry> entries;
  final Map<String, SyncFolderEntry> hiddenEntries;
  final Map<String, String> preparedPathsBySourceId;
  final bool migrateLegacyFolderResult;
  final bool removeOrQuarantineResult;
  final bool moveToHiddenTrashFails;
  final List<String> releasedPreparedPaths = [];
  final List<SyncFolderEntry> removedEntries = [];
  final List<SyncFolderEntry> movedToTrash = [];
  final List<String> restoredFromTrash = [];
  final List<String> removedHiddenTrash = [];
  bool migrateCalled = false;

  @override
  int get storageBackendVersion => 1;

  @override
  Future<String> displayPath() async => directory.path;

  @override
  Future<bool> isConfigured() async => true;

  @override
  Future<List<SyncFolderEntry>> importFiles(List<String> sourcePaths) async {
    // Like the real sources, a missing file is skipped without a word.
    return [
      for (final path in sourcePaths)
        if (File(path).existsSync())
          SyncFolderEntry(
            sourceId: path,
            relativePath: path.split(RegExp(r'[\\/]')).last,
            modifiedAt: DateTime.parse('2026-04-19T12:00:00Z'),
            sizeBytes: 1,
          ),
    ];
  }

  @override
  Future<List<SyncFolderEntry>> listEntries() async => entries;

  @override
  Future<Stream<void>> watch() async => const Stream.empty();

  @override
  Future<String> prepareUpload(SyncFolderEntry entry) async {
    return preparedPathsBySourceId[entry.sourceId] ?? entry.sourceId;
  }

  @override
  Future<void> releasePreparedUpload(String preparedPath) async {
    releasedPreparedPaths.add(preparedPath);
  }

  @override
  Future<String?> moveToHiddenTrash(
    SyncFolderEntry entry, {
    required String reason,
  }) async {
    if (moveToHiddenTrashFails) {
      return null;
    }
    movedToTrash.add(entry);
    entries.removeWhere(
      (candidate) => candidate.relativePath == entry.relativePath,
    );
    final trashRelativePath =
        '.gallerynet-trash/${entry.relativePath.split('/').last}';
    hiddenEntries[trashRelativePath] = SyncFolderEntry(
      sourceId: '${directory.path}/$trashRelativePath',
      relativePath: trashRelativePath,
      modifiedAt: entry.modifiedAt,
      sizeBytes: entry.sizeBytes,
    );
    return trashRelativePath;
  }

  @override
  Future<SyncFolderEntry?> restoreFromHiddenTrash({
    required String trashRelativePath,
    required String targetRelativePath,
  }) async {
    restoredFromTrash.add(trashRelativePath);
    final hidden = hiddenEntries.remove(trashRelativePath);
    if (hidden == null) {
      return null;
    }
    final restored = SyncFolderEntry(
      sourceId: '${directory.path}/$targetRelativePath',
      relativePath: targetRelativePath,
      modifiedAt: hidden.modifiedAt,
      sizeBytes: hidden.sizeBytes,
    );
    entries.add(restored);
    return restored;
  }

  @override
  Future<bool> removeHiddenTrash(
    String trashRelativePath, {
    required String reason,
  }) async {
    removedHiddenTrash.add(trashRelativePath);
    hiddenEntries.remove(trashRelativePath);
    return true;
  }

  @override
  Future<bool> removeOrQuarantine(
    SyncFolderEntry entry, {
    required String reason,
  }) async {
    removedEntries.add(entry);
    return removeOrQuarantineResult;
  }

  @override
  Future<bool> migrateLegacyFolder() async {
    migrateCalled = true;
    return migrateLegacyFolderResult;
  }
}
