import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:gallerynet_client_core/core/models/offline_item.dart';
import 'package:gallerynet_client_core/core/storage/preferences_service.dart';
import 'package:gallerynet_client_core/features/offline/data/offline_repository.dart';
import 'package:path/path.dart' as p;
import 'package:shared_preferences/shared_preferences.dart';

/// These run against the real [PreferencesService] (over mocked
/// SharedPreferences) and real files in a temp directory, because the whole
/// point of this repository is reconciling the preferences index against what
/// is actually on disk. Faking either side would test nothing.
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late Directory tempDir;
  late PreferencesService preferences;
  late OfflineRepository repository;

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    tempDir = await Directory.systemTemp.createTemp('offline_repo_test');
    preferences = PreferencesService();
    repository = OfflineRepository(preferences);
  });

  tearDown(() async {
    if (await tempDir.exists()) {
      await tempDir.delete(recursive: true);
    }
  });

  Future<OfflineItem> pinned(String id, {bool createFile = true}) async {
    final path = p.join(tempDir.path, '$id.jpg');
    if (createFile) {
      await File(path).writeAsString('content-$id');
    }
    return OfflineItem(
      mediaId: id,
      originalFilename: '$id.jpg',
      mediaType: 'image',
      localPath: path,
      downloadedAt: DateTime.utc(2026, 8, 5),
      sizeBytes: 10,
    );
  }

  group('readAll', () {
    test('is empty before anything is pinned', () async {
      expect(await repository.readAll(), isEmpty);
    });

    test('returns items whose files still exist', () async {
      await preferences.writeOfflineItems([
        await pinned('a'),
        await pinned('b'),
      ]);

      final items = await repository.readAll();

      expect(items.map((i) => i.mediaId), ['a', 'b']);
    });

    test('drops entries whose file vanished', () async {
      // A user clearing app storage, or an OS cache sweep, leaves the index
      // pointing at files that are gone. Serving those would show broken tiles.
      await preferences.writeOfflineItems([
        await pinned('present'),
        await pinned('missing', createFile: false),
      ]);

      final items = await repository.readAll();

      expect(items.map((i) => i.mediaId), ['present']);
    });

    test('persists the pruning, so the next read is already clean', () async {
      await preferences.writeOfflineItems([
        await pinned('present'),
        await pinned('missing', createFile: false),
      ]);

      await repository.readAll();

      expect((await preferences.readOfflineItems()).map((i) => i.mediaId), [
        'present',
      ]);
    });

    test('does not rewrite preferences when nothing was pruned', () async {
      await preferences.writeOfflineItems([await pinned('a')]);

      final items = await repository.readAll();

      expect(items, hasLength(1));
      expect(await preferences.readOfflineItems(), hasLength(1));
    });
  });

  group('upsert', () {
    test('adds a new item at the front', () async {
      await repository.upsert(await pinned('a'));
      await repository.upsert(await pinned('b'));

      expect((await repository.readAll()).map((i) => i.mediaId), ['b', 'a']);
    });

    test('replaces an existing item for the same media id', () async {
      await repository.upsert(await pinned('a'));
      final replacement = (await pinned('a')).copyWithNothing();

      await repository.upsert(replacement);

      final items = await repository.readAll();
      expect(items, hasLength(1));
      expect(items.single.mediaId, 'a');
    });
  });

  group('remove', () {
    test('deletes the file and drops the entry', () async {
      final item = await pinned('a');
      await repository.upsert(item);

      await repository.remove('a');

      expect(await repository.readAll(), isEmpty);
      expect(await File(item.localPath).exists(), isFalse);
    });

    test('leaves other pins untouched', () async {
      final keep = await pinned('keep');
      await repository.upsert(await pinned('drop'));
      await repository.upsert(keep);

      await repository.remove('drop');

      expect((await repository.readAll()).map((i) => i.mediaId), ['keep']);
      expect(await File(keep.localPath).exists(), isTrue);
    });

    test('removing an unknown id is a no-op, not an error', () async {
      await repository.upsert(await pinned('a'));

      await repository.remove('nope');

      expect(await repository.readAll(), hasLength(1));
    });
  });

  group('removeAll', () {
    test('removes every listed id and its file', () async {
      final a = await pinned('a');
      final b = await pinned('b');
      final c = await pinned('c');
      await preferences.writeOfflineItems([a, b, c]);

      await repository.removeAll(['a', 'c']);

      expect((await repository.readAll()).map((i) => i.mediaId), ['b']);
      expect(await File(a.localPath).exists(), isFalse);
      expect(await File(c.localPath).exists(), isFalse);
      expect(await File(b.localPath).exists(), isTrue);
    });

    test('an empty list touches nothing', () async {
      await preferences.writeOfflineItems([await pinned('a')]);

      await repository.removeAll([]);

      expect(await repository.readAll(), hasLength(1));
    });

    test('an already-missing file does not abort the rest', () async {
      await preferences.writeOfflineItems([
        await pinned('gone', createFile: false),
        await pinned('here'),
      ]);

      await repository.removeAll(['gone', 'here']);

      expect(await repository.readAll(), isEmpty);
    });
  });

  group('clearAll', () {
    test('deletes every file and empties the index', () async {
      final a = await pinned('a');
      final b = await pinned('b');
      await preferences.writeOfflineItems([a, b]);

      await repository.clearAll();

      expect(await repository.readAll(), isEmpty);
      expect(await File(a.localPath).exists(), isFalse);
      expect(await File(b.localPath).exists(), isFalse);
    });

    test('clears the index even when a file is already gone', () async {
      // This runs on logout. If a missing file could abort it, another
      // account's pins would survive the switch.
      await preferences.writeOfflineItems([
        await pinned('gone', createFile: false),
      ]);

      await repository.clearAll();

      expect(await preferences.readOfflineItems(), isEmpty);
    });

    test('on an empty index it is a no-op', () async {
      await repository.clearAll();

      expect(await repository.readAll(), isEmpty);
    });
  });
}

extension on OfflineItem {
  /// A distinct instance carrying the same identity, for replacement tests.
  OfflineItem copyWithNothing() => OfflineItem(
    mediaId: mediaId,
    originalFilename: originalFilename,
    mediaType: mediaType,
    localPath: localPath,
    downloadedAt: downloadedAt,
    sizeBytes: sizeBytes + 1,
  );
}
