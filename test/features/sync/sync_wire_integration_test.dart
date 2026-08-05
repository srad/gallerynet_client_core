import 'package:flutter_test/flutter_test.dart';
import 'package:gallerynet_client_core/core/db/in_memory_local_store.dart';
import 'package:gallerynet_client_core/core/storage/preferences_service.dart';
import 'package:gallerynet_client_core/features/sync/data/sync_repository.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:gallerynet_client_core/testing.dart';
import 'wire_harness.dart';

// The adapter and wire-format builders live in `wire_harness.dart` so the
// adversarial tests drive the same HTTP-level path these happy-path tests do.

Map<String, dynamic> _wireMedia(String id, {bool favorite = false}) =>
    wireMedia(id, favorite: favorite);

Map<String, dynamic> _wirePage(
  int cursor,
  int serverCursor,
  List<Map<String, dynamic>> events,
) => wirePage(cursor, serverCursor, events);

Map<String, dynamic> _wireEvent(int id, String type, Object? payload) =>
    wireEvent(id, type, payload);

SyncRepository _repo(Map<int, Object> pages, PreferencesService prefs) =>
    wireRepo(SyncWireAdapter(pages), prefs);

// ── tests ─────────────────────────────────────────────────────────────────────

void main() {
  setUp(() => SharedPreferences.setMockInitialValues({}));

  test('wire media.created adds items to the local store', () async {
    final store = InMemoryLocalStore();
    final r = _repo({
      0: _wirePage(2, 2, [
        _wireEvent(1, 'media.created', _wireMedia('m1')),
        _wireEvent(2, 'media.created', _wireMedia('m2', favorite: true)),
      ]),
    }, PreferencesService());

    await r.fetchAndApplyAll(testSession, store);

    final items = await store.allMedia();
    expect(items.map((m) => m.id), containsAll(['m1', 'm2']));
    expect(items.firstWhere((m) => m.id == 'm2').isFavorite, isTrue);
    expect(await store.readCursor(), 2);
  });

  test('multi-page sync drains all pages and lands at final cursor', () async {
    final store = InMemoryLocalStore();
    final r = _repo({
      0: _wirePage(2, 4, [
        _wireEvent(1, 'media.created', _wireMedia('a')),
        _wireEvent(2, 'media.created', _wireMedia('b')),
      ]),
      2: _wirePage(4, 4, [
        _wireEvent(3, 'media.created', _wireMedia('c')),
        _wireEvent(4, 'media.created', _wireMedia('d')),
      ]),
    }, PreferencesService());

    await r.fetchAndApplyAll(testSession, store);

    final ids = (await store.allMedia()).map((m) => m.id).toSet();
    expect(ids, {'a', 'b', 'c', 'd'});
    expect(await store.readCursor(), 4);
  });

  test('wire folder.created + folder.media_added builds membership', () async {
    final store = InMemoryLocalStore();
    final r = _repo({
      0: _wirePage(3, 3, [
        _wireEvent(1, 'media.created', _wireMedia('m1')),
        _wireEvent(2, 'folder.created', {'id': 'f1', 'name': 'Holidays'}),
        _wireEvent(3, 'folder.media_added', {
          'folder_id': 'f1',
          'media_ids': ['m1'],
        }),
      ]),
    }, PreferencesService());

    await r.fetchAndApplyAll(testSession, store);

    expect(store.folderExists('f1'), isTrue);
    expect(await store.mediaInFolder('f1'), ['m1']);
  });

  test('wire media.deleted marks item as trashed', () async {
    final store = InMemoryLocalStore();
    final r = _repo({
      0: _wirePage(2, 2, [
        _wireEvent(1, 'media.created', _wireMedia('m1')),
        _wireEvent(2, 'media.deleted', {'id': 'm1'}),
      ]),
    }, PreferencesService());

    await r.fetchAndApplyAll(testSession, store);

    expect(store.isTrashed('m1'), isTrue);
    expect(await store.readCursor(), 2);
  });

  test(
    'malformed media.created payload yields no-op without crashing',
    () async {
      // SyncEvent.fromJson catches the MediaSummary parse failure and falls back
      // to SyncEventUnknown. The cursor must still advance.
      final store = InMemoryLocalStore();
      final r = _repo({
        0: _wirePage(1, 1, [_wireEvent(1, 'media.created', null)]),
      }, PreferencesService());

      await r.fetchAndApplyAll(testSession, store);

      expect(await store.allMedia(), isEmpty);
      expect(await store.readCursor(), 1);
    },
  );

  test('prefs cursor mirrors store cursor after a successful apply', () async {
    final store = InMemoryLocalStore();
    final prefs = PreferencesService();
    final r = _repo({
      0: _wirePage(3, 3, [
        _wireEvent(1, 'media.created', _wireMedia('x')),
        _wireEvent(2, 'media.created', _wireMedia('y')),
        _wireEvent(3, 'folder.created', {'id': 'f1', 'name': 'Test'}),
      ]),
    }, prefs);

    await r.fetchAndApplyAll(testSession, store);

    expect(await store.readCursor(), 3);
    expect(await prefs.readSyncCursor(), 3);
  });

  test('wire media.deleted_batch marks all listed ids trashed', () async {
    final store = InMemoryLocalStore();
    final r = _repo({
      0: _wirePage(4, 4, [
        _wireEvent(1, 'media.created', _wireMedia('a')),
        _wireEvent(2, 'media.created', _wireMedia('b')),
        _wireEvent(3, 'media.created', _wireMedia('c')),
        _wireEvent(4, 'media.deleted_batch', {
          'ids': ['a', 'c'],
        }),
      ]),
    }, PreferencesService());

    await r.fetchAndApplyAll(testSession, store);

    final remaining = (await store.allMedia()).map((m) => m.id).toList();
    expect(remaining, ['b']);
    expect(store.isTrashed('a'), isTrue);
    expect(store.isTrashed('c'), isTrue);
  });

  test('wire trash.emptied removes only listed trashed ids', () async {
    final store = InMemoryLocalStore();
    final r = _repo({
      0: _wirePage(5, 5, [
        _wireEvent(1, 'media.created', _wireMedia('a')),
        _wireEvent(2, 'media.created', _wireMedia('b')),
        _wireEvent(3, 'media.deleted', {'id': 'a'}),
        _wireEvent(4, 'media.deleted', {'id': 'b'}),
        _wireEvent(5, 'trash.emptied', {
          'ids': ['a'],
          'count': 1,
        }),
      ]),
    }, PreferencesService());

    await r.fetchAndApplyAll(testSession, store);

    expect((await store.allMedia()).map((m) => m.id), isEmpty);
    expect(store.isTrashed('b'), isTrue);
    expect(await store.readCursor(), 5);
  });
}
