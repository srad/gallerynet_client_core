import 'package:flutter_test/flutter_test.dart';
import 'package:gallerynet_client_core/core/db/in_memory_local_store.dart';
import 'package:gallerynet_client_core/core/models/sync_changes_page.dart';
import 'package:gallerynet_client_core/core/models/sync_event_entry.dart';
import 'package:gallerynet_client_core/features/sync/application/delta_replay.dart';

SyncEventEntry entry(int id, String type, {Map<String, dynamic>? payload}) {
  return SyncEventEntry(
    id: id,
    eventType: type,
    createdAt: DateTime.fromMillisecondsSinceEpoch(0, isUtc: true),
    payload: payload,
  );
}

SyncChangesPage page(List<SyncEventEntry> events, int nextCursor) {
  return SyncChangesPage(
    events: events,
    nextCursor: nextCursor,
    serverCursor: nextCursor,
  );
}

Map<String, dynamic> mediaPayload(
  String id, {
  String originalFilename = 'IMG.jpg',
  bool favorite = false,
}) {
  return {
    'id': id,
    'filename': 'ab/cd/$id.jpg',
    'original_filename': originalFilename,
    'media_type': 'image',
    'uploaded_at': '2026-04-20T09:00:00Z',
    'original_date': '2026-04-20T08:00:00Z',
    'size_bytes': 1024,
    'is_favorite': favorite,
  };
}

void main() {
  group('DeltaReplay.applyPage', () {
    test(
      'media.created then media.updated leaves the row at latest fields',
      () async {
        final store = InMemoryLocalStore();
        final replay = DeltaReplay(store);

        await replay.applyPage(
          page([
            entry(1, 'media.created', payload: mediaPayload('m1')),
            entry(
              2,
              'media.updated',
              payload: mediaPayload(
                'm1',
                originalFilename: 'RENAMED.jpg',
                favorite: true,
              ),
            ),
          ], 2),
        );

        final all = await store.allMedia();
        expect(all.single.id, 'm1');
        expect(all.single.originalFilename, 'RENAMED.jpg');
        expect(all.single.isFavorite, isTrue);
        expect(await store.readCursor(), 2);
      },
    );

    test('media.deleted_batch marks only the listed ids as trashed', () async {
      final store = InMemoryLocalStore();
      final replay = DeltaReplay(store);

      await replay.applyPage(
        page([
          entry(1, 'media.created', payload: mediaPayload('a')),
          entry(2, 'media.created', payload: mediaPayload('b')),
          entry(3, 'media.created', payload: mediaPayload('c')),
        ], 3),
      );
      await replay.applyPage(
        page([
          entry(
            4,
            'media.deleted_batch',
            payload: {
              'ids': ['a', 'c'],
            },
          ),
        ], 4),
      );

      final remaining = (await store.allMedia()).map((m) => m.id).toList();
      expect(remaining, ['b']);
      expect(store.isTrashed('a'), isTrue);
      expect(store.isTrashed('c'), isTrue);
      expect(await store.readCursor(), 4);
    });

    test(
      'folder.media_added then folder.media_removed leaves membership empty',
      () async {
        final store = InMemoryLocalStore();
        final replay = DeltaReplay(store);

        await replay.applyPage(
          page([
            entry(
              1,
              'folder.media_added',
              payload: {
                'folder_id': 'f1',
                'media_ids': ['m1', 'm2'],
              },
            ),
            entry(
              2,
              'folder.media_removed',
              payload: {
                'folder_id': 'f1',
                'media_ids': ['m1', 'm2'],
              },
            ),
          ], 2),
        );

        expect(await store.mediaInFolder('f1'), isEmpty);
      },
    );

    test('library.purged empties every table', () async {
      final store = InMemoryLocalStore();
      final replay = DeltaReplay(store);

      await replay.applyPage(
        page([
          entry(1, 'media.created', payload: mediaPayload('m1')),
          entry(2, 'folder.created', payload: {'id': 'f1', 'name': 'Trips'}),
          entry(
            3,
            'folder.media_added',
            payload: {
              'folder_id': 'f1',
              'media_ids': ['m1'],
            },
          ),
        ], 3),
      );
      await replay.applyPage(page([entry(4, 'library.purged')], 4));

      expect(await store.allMedia(), isEmpty);
      expect(store.folderExists('f1'), isFalse);
      expect(await store.mediaInFolder('f1'), isEmpty);
      expect(await store.readCursor(), 4);
    });

    test('folder.reordered writes each id\'s index as sort_order', () async {
      final store = InMemoryLocalStore();
      final replay = DeltaReplay(store);

      await replay.applyPage(
        page([
          entry(1, 'folder.created', payload: {'id': 'a', 'name': 'A'}),
          entry(2, 'folder.created', payload: {'id': 'b', 'name': 'B'}),
          entry(3, 'folder.created', payload: {'id': 'c', 'name': 'C'}),
        ], 3),
      );
      await replay.applyPage(
        page([
          entry(
            4,
            'folder.reordered',
            payload: {
              'ids': ['c', 'a', 'b'],
            },
          ),
        ], 4),
      );

      expect(store.folder('c')?['sort_order'], 0);
      expect(store.folder('a')?['sort_order'], 1);
      expect(store.folder('b')?['sort_order'], 2);
      expect(await store.readCursor(), 4);
    });

    test('media.disposed with plural ids removes every listed media', () async {
      final store = InMemoryLocalStore();
      final replay = DeltaReplay(store);

      await replay.applyPage(
        page([
          entry(1, 'media.created', payload: mediaPayload('a')),
          entry(2, 'media.created', payload: mediaPayload('b')),
          entry(3, 'media.created', payload: mediaPayload('c')),
        ], 3),
      );
      await replay.applyPage(
        page([
          entry(
            4,
            'media.disposed',
            payload: {
              'ids': ['a', 'c'],
            },
          ),
        ], 4),
      );

      final remaining = (await store.allMedia()).map((m) => m.id).toList();
      expect(remaining, ['b']);
      expect(await store.readCursor(), 4);
    });

    test('trash.emptied removes only listed trashed media', () async {
      final store = InMemoryLocalStore();
      final replay = DeltaReplay(store);

      await replay.applyPage(
        page([
          entry(1, 'media.created', payload: mediaPayload('a')),
          entry(2, 'media.created', payload: mediaPayload('b')),
          entry(3, 'media.created', payload: mediaPayload('c')),
          entry(4, 'media.deleted', payload: {'id': 'a'}),
          entry(5, 'media.deleted', payload: {'id': 'b'}),
        ], 5),
      );
      await replay.applyPage(
        page([
          entry(
            6,
            'trash.emptied',
            payload: {
              'ids': ['a'],
              'count': 1,
            },
          ),
        ], 6),
      );

      expect(store.isTrashed('a'), isFalse);
      expect(store.isTrashed('b'), isTrue);
      expect((await store.allMedia()).map((m) => m.id), ['c']);
      expect(await store.readCursor(), 6);
    });

    test('media.disposed accepts singular id for backward compat', () async {
      final store = InMemoryLocalStore();
      final replay = DeltaReplay(store);

      await replay.applyPage(
        page([entry(1, 'media.created', payload: mediaPayload('only'))], 1),
      );
      await replay.applyPage(
        page([
          entry(2, 'media.disposed', payload: {'id': 'only'}),
        ], 2),
      );

      expect(await store.allMedia(), isEmpty);
    });

    test(
      'media.restored with plural ids clears trashed flag for each',
      () async {
        final store = InMemoryLocalStore();
        final replay = DeltaReplay(store);

        await replay.applyPage(
          page([
            entry(1, 'media.created', payload: mediaPayload('a')),
            entry(2, 'media.created', payload: mediaPayload('b')),
            entry(3, 'media.deleted', payload: {'id': 'a'}),
            entry(4, 'media.deleted', payload: {'id': 'b'}),
          ], 4),
        );
        expect(store.isTrashed('a'), isTrue);
        expect(store.isTrashed('b'), isTrue);

        await replay.applyPage(
          page([
            entry(
              5,
              'media.restored',
              payload: {
                'ids': ['a', 'b'],
              },
            ),
          ], 5),
        );

        expect(store.isTrashed('a'), isFalse);
        expect(store.isTrashed('b'), isFalse);
      },
    );

    test(
      'media.restored then media.moved untrashes and adopts the server name',
      () async {
        final store = InMemoryLocalStore();
        final replay = DeltaReplay(store);

        await replay.applyPage(
          page([
            entry(1, 'media.created', payload: mediaPayload('a')),
            entry(2, 'media.created', payload: mediaPayload('b')),
            entry(3, 'media.deleted', payload: {'id': 'a'}),
          ], 3),
        );
        await replay.applyPage(
          page([
            entry(
              4,
              'media.restored',
              payload: {
                'ids': ['a'],
              },
            ),
            entry(
              5,
              'media.moved',
              payload: {
                'items': [
                  {
                    'id': 'a',
                    'folder_path': 'Trips/Rome',
                    'original_filename': 'IMG (1).jpg',
                  },
                  // Not cached here: skipped, not created.
                  {
                    'id': 'unknown',
                    'folder_path': '',
                    'original_filename': 'x.jpg',
                  },
                ],
              },
            ),
          ], 5),
        );

        final byId = {for (final m in await store.allMedia()) m.id: m};
        expect(store.isTrashed('a'), isFalse);
        expect(byId['a']!.originalFilename, 'IMG (1).jpg');
        expect(byId['b']!.originalFilename, 'IMG.jpg');
        expect(byId.containsKey('unknown'), isFalse);
        expect(await store.readCursor(), 5);
      },
    );

    test(
      'media.tags_updated with plural ids sets tags on every listed media',
      () async {
        final store = InMemoryLocalStore();
        final replay = DeltaReplay(store);

        await replay.applyPage(
          page([
            entry(1, 'media.created', payload: mediaPayload('a')),
            entry(2, 'media.created', payload: mediaPayload('b')),
          ], 2),
        );
        await replay.applyPage(
          page([
            entry(
              3,
              'media.tags_updated',
              payload: {
                'ids': ['a', 'b'],
                'tags': ['beach', 'summer'],
              },
            ),
          ], 3),
        );

        expect(await store.mediaTags('a'), ['beach', 'summer']);
        expect(await store.mediaTags('b'), ['beach', 'summer']);
      },
    );

    test(
      'unknown event_type does not throw and cursor still advances',
      () async {
        final store = InMemoryLocalStore();
        final replay = DeltaReplay(store);

        await replay.applyPage(
          page([
            entry(1, 'experiment.future_event', payload: {'anything': 1}),
          ], 1),
        );

        expect(await store.readCursor(), 1);
      },
    );

    test(
      'a poison event is isolated: prior events stay applied, cursor advances, '
      'no wedge',
      () async {
        final store = _ExplodingStore();
        final failures = <String>[];
        final replay = DeltaReplay(store, onApplyFailed: failures.add);

        final result = await replay.applyPage(
          page([
            entry(1, 'media.created', payload: mediaPayload('m1')),
            entry(2, 'media.created', payload: mediaPayload('m2')),
          ], 2),
        );

        // e1 applied and persists; e2 failed to apply and its transaction rolled
        // back — but the whole page does NOT roll back and does NOT throw.
        expect((await store.allMedia()).map((m) => m.id), ['m1']);
        expect(result.applied.map((e) => e.id), [1]);
        expect(result.failed.map((e) => e.id), [2]);
        // Never wedge: the cursor advances past the poison event so the next
        // drain can't re-fetch and re-fail on it forever.
        expect(await store.readCursor(), 2);
        // The failure is surfaced to the sync-health signal.
        expect(failures, ['media.created']);
      },
    );

    test('one poison event among many: all others apply, cursor reaches '
        'nextCursor, exactly one failure', () async {
      final store = _PoisonMediaStore('m3');
      final failures = <String>[];
      final replay = DeltaReplay(store, onApplyFailed: failures.add);

      final result = await replay.applyPage(
        page([
          entry(1, 'media.created', payload: mediaPayload('m1')),
          entry(2, 'media.created', payload: mediaPayload('m2')),
          entry(3, 'media.created', payload: mediaPayload('m3')), // poison
          entry(4, 'media.created', payload: mediaPayload('m4')),
        ], 4),
      );

      expect((await store.allMedia()).map((m) => m.id).toSet(), {
        'm1',
        'm2',
        'm4',
      });
      expect(result.applied.map((e) => e.id), [1, 2, 4]);
      expect(result.failed.map((e) => e.id), [3]);
      expect(await store.readCursor(), 4);
      expect(failures, ['media.created']);
    });

    test(
      'person.created upserts the person, person.deleted removes it',
      () async {
        final store = InMemoryLocalStore();
        final replay = DeltaReplay(store);

        await replay.applyPage(
          page([
            entry(
              1,
              'person.created',
              payload: {'id': 'p1', 'name': 'Alice', 'is_hidden': false},
            ),
          ], 1),
        );
        expect(store.person('p1')?['name'], 'Alice');

        await replay.applyPage(
          page([
            entry(2, 'person.deleted', payload: {'id': 'p1'}),
          ], 2),
        );
        expect(store.person('p1'), isNull);
      },
    );

    test(
      'person.merged remaps face assignments and drops the source person',
      () async {
        final store = InMemoryLocalStore();
        final replay = DeltaReplay(store);

        await replay.applyPage(
          page([
            entry(1, 'person.created', payload: {'id': 'src', 'name': 'A'}),
            entry(2, 'person.created', payload: {'id': 'tgt', 'name': 'B'}),
            entry(
              3,
              'face.assigned',
              payload: {'face_id': 'f1', 'person_id': 'src'},
            ),
            entry(
              4,
              'face.assigned',
              payload: {'face_id': 'f2', 'person_id': 'src'},
            ),
            entry(
              5,
              'person.merged',
              payload: {'source_id': 'src', 'target_id': 'tgt'},
            ),
          ], 5),
        );

        expect(store.person('src'), isNull);
        expect(store.person('tgt'), isNotNull);
        expect(store.faceAssignment('f1'), 'tgt');
        expect(store.faceAssignment('f2'), 'tgt');
      },
    );

    test('face.unassigned drops the face from the assignment table', () async {
      final store = InMemoryLocalStore();
      final replay = DeltaReplay(store);

      await replay.applyPage(
        page([
          entry(
            1,
            'face.assigned',
            payload: {'face_id': 'f1', 'person_id': 'p1'},
          ),
          entry(2, 'face.unassigned', payload: {'face_id': 'f1'}),
        ], 2),
      );

      expect(store.faceAssignment('f1'), isNull);
    });

    test(
      'share.* events are parsed but skip apply (mobile parks shares)',
      () async {
        final store = InMemoryLocalStore();
        final replay = DeltaReplay(store);

        // Ingesting share events must not throw and must still advance the
        // cursor — they're a no-op on the local store.
        await replay.applyPage(
          page([
            entry(1, 'share.created', payload: {'id': 's1', 'name': 'Friends'}),
            entry(2, 'share.updated', payload: {'id': 's1', 'name': 'Family'}),
            entry(3, 'share.deleted', payload: {'id': 's1'}),
          ], 3),
        );
        expect(await store.readCursor(), 3);
      },
    );
  });
}

/// Store that throws on the second upsertMedia call — exercises the
/// snapshot/restore path in [InMemoryLocalStore.applyInTransaction].
class _ExplodingStore extends InMemoryLocalStore {
  int _upserts = 0;

  @override
  Future<void> upsertMedia(media) async {
    _upserts++;
    if (_upserts >= 2) {
      throw StateError('boom');
    }
    await super.upsertMedia(media);
  }
}

/// Store that throws only when upserting the media whose id is [poisonId] —
/// exercises isolation of a single poison event surrounded by healthy ones.
class _PoisonMediaStore extends InMemoryLocalStore {
  _PoisonMediaStore(this.poisonId);

  final String poisonId;

  @override
  Future<void> upsertMedia(media) async {
    if (media.id == poisonId) {
      throw StateError('poison $poisonId');
    }
    await super.upsertMedia(media);
  }
}
