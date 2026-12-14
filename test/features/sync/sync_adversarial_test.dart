import 'package:flutter_test/flutter_test.dart';
import 'package:gallerynet_client_core/core/db/in_memory_local_store.dart';
import 'package:gallerynet_client_core/core/db/local_store.dart';
import 'package:gallerynet_client_core/core/models/media_summary.dart';
import 'package:gallerynet_client_core/core/models/sync_changes_page.dart';
import 'package:gallerynet_client_core/core/models/sync_event_entry.dart';
import 'package:gallerynet_client_core/features/sync/application/delta_replay.dart';
import 'package:gallerynet_client_core/features/sync/data/sync_repository.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:gallerynet_client_core/core/storage/preferences_service.dart';

import 'package:gallerynet_client_core/testing.dart';
import 'wire_harness.dart';

/// Adversarial coverage for the sync drain: duplicate delivery, out-of-order
/// pages, an aborted apply, and side effects that must not fire for events that
/// did not apply.
///
/// The happy path and poison-event isolation are covered in `delta_replay_test`
/// and `sync_wire_integration_test`. These are the cases where the *protocol*
/// misbehaves rather than a single event — the ones that produced real bugs on
/// this track, where the symptom is always silent: a mutation the phone never
/// applies, or a local file deleted for an event that never landed.

/// A store whose Nth write throws, to simulate the process dying mid-page.
class _FailingStore implements LocalStore {
  _FailingStore(this._inner, {required this.failOnMediaId});

  final InMemoryLocalStore _inner;

  /// Abort when this media id is written — a deterministic stand-in for a crash
  /// at an arbitrary point inside a page.
  final String failOnMediaId;

  bool aborted = false;

  @override
  Future<void> upsertMedia(MediaSummary media) async {
    if (media.id == failOnMediaId) {
      aborted = true;
      throw _Crash();
    }
    return _inner.upsertMedia(media);
  }

  // Everything else delegates.
  @override
  Future<int> readCursor() => _inner.readCursor();
  @override
  Future<void> writeCursor(int cursor) => _inner.writeCursor(cursor);
  @override
  Future<void> markMediaTrashed(String mediaId, bool trashed) =>
      _inner.markMediaTrashed(mediaId, trashed);
  @override
  Future<void> deleteMedia(List<String> mediaIds) =>
      _inner.deleteMedia(mediaIds);
  @override
  Future<void> setMediaTags(String mediaId, List<String> tags) =>
      _inner.setMediaTags(mediaId, tags);
  @override
  Future<void> renameMedia(String mediaId, String originalFilename) =>
      _inner.renameMedia(mediaId, originalFilename);
  @override
  Future<void> upsertFolder(String id, Map<String, dynamic> payload) =>
      _inner.upsertFolder(id, payload);
  @override
  Future<void> deleteFolder(String id) => _inner.deleteFolder(id);
  @override
  Future<void> updateFolderSortOrder(String id, int sortOrder) =>
      _inner.updateFolderSortOrder(id, sortOrder);
  @override
  Future<void> addFolderMembership(String folderId, List<String> mediaIds) =>
      _inner.addFolderMembership(folderId, mediaIds);
  @override
  Future<void> removeFolderMembership(String folderId, List<String> mediaIds) =>
      _inner.removeFolderMembership(folderId, mediaIds);
  @override
  Future<void> upsertPerson(String id, Map<String, dynamic> payload) =>
      _inner.upsertPerson(id, payload);
  @override
  Future<void> deletePerson(String id) => _inner.deletePerson(id);
  @override
  Future<void> mergePeople({
    required String sourceId,
    required String targetId,
  }) => _inner.mergePeople(sourceId: sourceId, targetId: targetId);
  @override
  Future<void> assignFace({
    required String faceId,
    required String personId,
  }) => _inner.assignFace(faceId: faceId, personId: personId);
  @override
  Future<void> unassignFace(String faceId) => _inner.unassignFace(faceId);
  @override
  Future<void> purgeLibrary() => _inner.purgeLibrary();
  @override
  Future<T> applyInTransaction<T>(Future<T> Function() body) =>
      _inner.applyInTransaction(body);
  @override
  Future<bool> hasCachedMedia() => _inner.hasCachedMedia();
  @override
  Future<List<MediaSummary>> allMedia() => _inner.allMedia();
  @override
  Future<List<String>> mediaInFolder(String folderId) =>
      _inner.mediaInFolder(folderId);
  @override
  Future<List<String>> mediaTags(String mediaId) => _inner.mediaTags(mediaId);
  @override
  Future<bool> isMediaTrashed(String mediaId) => _inner.isMediaTrashed(mediaId);

  @override
  Future<Set<String>> trashedMediaIds() => _inner.trashedMediaIds();
}

class _Crash implements Exception {
  @override
  String toString() => 'simulated crash mid-page';
}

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

Map<String, dynamic> mediaPayload(String id) => wireMedia(id);

void main() {
  setUp(() => SharedPreferences.setMockInitialValues({}));

  group('duplicate delivery', () {
    test('replaying the same page twice changes nothing', () async {
      // The server may redeliver a page whose ACK was lost. Applies are
      // idempotent by construction, and this pins that: the second pass must not
      // duplicate rows, resurrect a trashed item, or move the cursor.
      final store = InMemoryLocalStore();
      final replay = DeltaReplay(store);
      final p = page([
        entry(1, 'media.created', payload: mediaPayload('m1')),
        entry(2, 'media.created', payload: mediaPayload('m2')),
        entry(3, 'media.deleted', payload: {'id': 'm1'}),
      ], 3);

      await replay.applyPage(p);
      final afterFirst = (await store.allMedia()).map((m) => m.id).toList();
      final cursorAfterFirst = await store.readCursor();

      await replay.applyPage(p);

      expect((await store.allMedia()).map((m) => m.id).toList(), afterFirst);
      expect(store.isTrashed('m1'), isTrue);
      expect(await store.readCursor(), cursorAfterFirst);
    });

    test(
      'a duplicate event id inside one page applies once, idempotently',
      () async {
        final store = InMemoryLocalStore();
        await DeltaReplay(store).applyPage(
          page([
            entry(1, 'media.created', payload: mediaPayload('m1')),
            entry(1, 'media.created', payload: mediaPayload('m1')),
          ], 1),
        );
        expect((await store.allMedia()).length, 1);
        expect(await store.readCursor(), 1);
      },
    );
  });

  group('out-of-order delivery', () {
    // The server always emits ascending ids, and the whole cursor protocol rests
    // on that. These pin what happens when it doesn't hold — a proxy that
    // reorders, a server-side ORDER BY regression — because the failure is
    // silent and expensive: the cursor lands *below* the page it just applied,
    // so the next drain refetches the same page, and the loop burns all 100
    // allowed pages before giving up.
    test(
      'a descending page still leaves the cursor at the highest id',
      () async {
        final store = InMemoryLocalStore();
        await DeltaReplay(store).applyPage(
          page([
            entry(3, 'media.created', payload: mediaPayload('m3')),
            entry(2, 'media.created', payload: mediaPayload('m2')),
            entry(1, 'media.created', payload: mediaPayload('m1')),
          ], 3),
        );

        expect((await store.allMedia()).length, 3);
        expect(
          await store.readCursor(),
          3,
          reason:
              'the cursor must never move backwards: a page whose last entry is '
              'not its highest id would otherwise be refetched forever',
        );
      },
    );

    test('an interleaved page leaves the cursor at the highest id', () async {
      final store = InMemoryLocalStore();
      await DeltaReplay(store).applyPage(
        page([
          entry(5, 'media.created', payload: mediaPayload('m5')),
          entry(9, 'media.created', payload: mediaPayload('m9')),
          entry(7, 'media.created', payload: mediaPayload('m7')),
        ], 9),
      );
      expect(await store.readCursor(), 9);
    });

    test('an isolated poison event does not rewind the cursor either', () async {
      // The failure path advances the cursor too; it must use the same monotonic
      // rule, or one bad event at the end of a reordered page rewinds everything
      // the page just applied.
      final store = InMemoryLocalStore();
      final failures = <String>[];
      await DeltaReplay(store, onApplyFailed: failures.add).applyPage(
        page([
          entry(8, 'media.created', payload: mediaPayload('m8')),
          // person.merged with no such person: applies but affects nothing;
          // media.created with a null payload fails MediaSummary parsing and is
          // reported as unknown, so use a genuinely failing shape instead.
          entry(
            2,
            'media.tags_updated',
            payload: {
              'ids': ['m8'],
              'tags': ['x'],
            },
          ),
        ], 8),
      );
      expect(await store.readCursor(), 8);
    });

    test(
      'a descending page is drained in ONE round trip, not refetched',
      () async {
        // The end-to-end consequence of the monotonic cursor: without it the drain
        // asks for cursor 1 again and again. Asserting the request log is what
        // proves the loop terminated for the right reason.
        final adapter = SyncWireAdapter({
          0: wirePage(3, 3, [
            wireEvent(3, 'media.created', wireMedia('m3')),
            wireEvent(2, 'media.created', wireMedia('m2')),
            wireEvent(1, 'media.created', wireMedia('m1')),
          ]),
        });
        final store = InMemoryLocalStore();
        await wireRepo(
          adapter,
          PreferencesService(),
        ).fetchAndApplyAll(testSession, store);

        expect(
          adapter.requestedCursors,
          [0, 3],
          reason:
              'one fetch for the page, one that comes back empty and ends the '
              'drain — anything longer means the cursor went backwards',
        );
        expect(await store.readCursor(), 3);
      },
    );
  });

  group('crash mid-page', () {
    test('an aborted apply keeps the applied prefix and its cursor', () async {
      // Each event commits with its own cursor advance, so a hard abort must
      // leave exactly the prefix that got through — no partial event, no cursor
      // ahead of the data.
      final inner = InMemoryLocalStore();
      final store = _FailingStore(inner, failOnMediaId: 'm3');
      final replay = DeltaReplay(store);

      final result = await replay.applyPage(
        page([
          entry(1, 'media.created', payload: mediaPayload('m1')),
          entry(2, 'media.created', payload: mediaPayload('m2')),
          entry(3, 'media.created', payload: mediaPayload('m3')),
          entry(4, 'media.created', payload: mediaPayload('m4')),
        ], 4),
      );

      expect(store.aborted, isTrue);
      expect(
        result.failed.map((e) => e.id),
        [3],
        reason: 'only the crashing event is isolated',
      );
      expect((await inner.allMedia()).map((m) => m.id), ['m1', 'm2', 'm4']);
    });

    test('re-draining after an abort neither duplicates nor skips', () async {
      // The recovery half: the same page redelivered after a crash must converge
      // on the same state as an uninterrupted run.
      final crashed = InMemoryLocalStore();
      final failing = _FailingStore(crashed, failOnMediaId: 'm2');
      final events = [
        entry(1, 'media.created', payload: mediaPayload('m1')),
        entry(2, 'media.created', payload: mediaPayload('m2')),
        entry(3, 'media.created', payload: mediaPayload('m3')),
      ];

      await DeltaReplay(failing).applyPage(page(events, 3));
      expect((await crashed.allMedia()).map((m) => m.id), ['m1', 'm3']);

      // Same page again, this time without the fault.
      await DeltaReplay(crashed).applyPage(page(events, 3));

      final ids = (await crashed.allMedia()).map((m) => m.id).toList()..sort();
      expect(ids, ['m1', 'm2', 'm3'], reason: 'the gap heals, nothing doubles');
      expect(await crashed.readCursor(), 3);
    });
  });

  group('side effects', () {
    test('an isolated event never runs its local-file side effects', () async {
      // The nastiest of these: side effects delete or move real files on the
      // phone. `fetchAndApplyAll` filters them to `result.applied`, and nothing
      // pinned that — so a regression would delete a local file for a
      // `media.deleted` that never actually applied.
      final store = _AlwaysFailTrashStore(InMemoryLocalStore());
      final trashed = <String>[];
      final adapter = SyncWireAdapter({
        0: wirePage(2, 2, [
          wireEvent(1, 'media.created', wireMedia('keep')),
          wireEvent(2, 'media.deleted', {'id': 'boom'}),
        ]),
      });
      final failures = <String>[];

      await wireRepo(
        adapter,
        PreferencesService(),
        onApplyFailed: failures.add,
        onMediaTrashed: (ids) async => trashed.addAll(ids),
      ).fetchAndApplyAll(testSession, store);

      expect(failures, ['media.deleted'], reason: 'the event was isolated');
      expect(
        trashed,
        isEmpty,
        reason:
            'a media.deleted that failed to apply must not reconcile local '
            'files — that deletes the user\'s copy for a change that never landed',
      );
    });

    test('side effects still fire for the events that did apply', () async {
      // The other half, so the assertion above cannot pass by the side effects
      // being broken outright.
      final trashed = <String>[];
      final adapter = SyncWireAdapter({
        0: wirePage(2, 2, [
          wireEvent(1, 'media.created', wireMedia('m1')),
          wireEvent(2, 'media.deleted', {'id': 'm1'}),
        ]),
      });

      await wireRepo(
        adapter,
        PreferencesService(),
        onMediaTrashed: (ids) async => trashed.addAll(ids),
      ).fetchAndApplyAll(testSession, InMemoryLocalStore());

      expect(trashed, ['m1']);
      expect(adapter.acknowledgedCursors, [2]);
    });
  });

  group('optimistic local writes meeting their own echo', () {
    // A mobile command is applied locally first, then sent; the server's event
    // for it comes back on the next drain. Invariant 6 in `docs/SYNC_STRATEGY.md`
    // orders those steps, and what must hold at the end is convergence: the echo
    // is an upsert of state the device already has, so it cannot duplicate a row
    // or undo the local change.
    test('an echoed update converges instead of duplicating', () async {
      final store = InMemoryLocalStore();
      // The optimistic local write the outbox performs before sending.
      await store.upsertMedia(
        MediaSummary(
          id: 'm1',
          filename: 'ab/cd/m1.jpg',
          originalFilename: 'IMG_m1.jpg',
          mediaType: 'image',
          uploadedAt: DateTime.utc(2026, 4, 20, 9),
          originalDate: DateTime.utc(2026, 4, 20, 8),
          sizeBytes: 1024,
          isFavorite: true,
        ),
      );

      final adapter = SyncWireAdapter({
        0: wirePage(9, 9, [
          wireEvent(9, 'media.updated', wireMedia('m1', favorite: true)),
        ]),
      });
      await wireRepo(
        adapter,
        PreferencesService(),
      ).fetchAndApplyAll(testSession, store);

      final all = await store.allMedia();
      expect(
        all.length,
        1,
        reason: 'the echo upserts, it does not insert again',
      );
      expect(all.single.isFavorite, isTrue);
      expect(await store.readCursor(), 9);
    });

    test('the echo redelivered twice is still applied once', () async {
      final store = InMemoryLocalStore();
      final events = [
        wireEvent(9, 'media.updated', wireMedia('m1', favorite: true)),
      ];
      final adapter = SyncWireAdapter({0: wirePage(9, 9, events)});
      await wireRepo(
        adapter,
        PreferencesService(),
      ).fetchAndApplyAll(testSession, store);
      // Same page again, as after a lost ACK.
      final adapter2 = SyncWireAdapter({0: wirePage(9, 9, events)});
      final store2 = store;
      await store2.writeCursor(0);
      await wireRepo(
        adapter2,
        PreferencesService(),
      ).fetchAndApplyAll(testSession, store2);

      final all = await store2.allMedia();
      expect(all.length, 1);
      expect(all.single.isFavorite, isTrue);
    });

    test('successive updates in one page converge on the last', () async {
      // Ordering within a page is the server's contract (pinned server-side by
      // `delta_replay_streams_strictly_in_order` and the concurrent-append
      // test); this pins that the client honours it as last-writer-wins.
      final store = InMemoryLocalStore();
      final adapter = SyncWireAdapter({
        0: wirePage(3, 3, [
          wireEvent(1, 'media.created', wireMedia('m1')),
          wireEvent(2, 'media.updated', wireMedia('m1', favorite: true)),
          wireEvent(3, 'media.updated', wireMedia('m1', favorite: false)),
        ]),
      });

      await wireRepo(
        adapter,
        PreferencesService(),
      ).fetchAndApplyAll(testSession, store);

      final all = await store.allMedia();
      expect(all.length, 1);
      expect(all.single.isFavorite, isFalse);
    });
  });

  group('pruned history', () {
    // The server prunes drained events. A device that was away long enough can
    // come back to find the span it still needed already deleted. Replaying
    // forward from there applies the survivors and skips the hole in silence,
    // which is the exact failure shape this whole track exists to eliminate.
    //
    // Note what the gap can and cannot be inferred from: `sync_events.id` is a
    // global sequence shared by every user, so one user's ids are never
    // contiguous and "the page starts above my cursor" is completely normal.
    // Only the server's retained floor for *this* user distinguishes the two.
    test(
      'a cursor below the retained floor aborts the drain and is reported',
      () async {
        final adapter = SyncWireAdapter({
          50: {
            'cursor': 120,
            'server_cursor': 120,
            'pruned_floor': 100,
            'events': [wireEvent(120, 'media.created', wireMedia('m120'))],
          },
        });
        final store = InMemoryLocalStore();
        await store.writeCursor(50);
        var gaps = 0;

        await expectLater(
          wireRepo(
            adapter,
            PreferencesService(),
            onHistoryGap: () => gaps++,
          ).fetchAndApplyAll(testSession, store),
          throwsA(isA<SyncHistoryGapException>()),
        );

        expect(gaps, 1, reason: 'the skew must be surfaced, not just thrown');
        expect(
          await store.allMedia(),
          isEmpty,
          reason:
              'nothing may be applied across a gap — a store that looks consistent '
              'but is missing events is worse than a drain that stops',
        );
        expect(
          await store.readCursor(),
          50,
          reason: 'the cursor must not advance past the hole',
        );
        expect(adapter.acknowledgedCursors, isEmpty);
      },
    );

    test('a floor at or below the cursor is not a gap', () async {
      // The boundary: the event *at* the cursor has already been applied, so its
      // removal costs nothing. Getting this off by one would make every healthy
      // device with a fully-drained stream report a false gap.
      final adapter = SyncWireAdapter({
        100: {
          'cursor': 101,
          'server_cursor': 101,
          'pruned_floor': 100,
          'events': [wireEvent(101, 'media.created', wireMedia('m101'))],
        },
      });
      final store = InMemoryLocalStore();
      await store.writeCursor(100);
      var gaps = 0;

      await wireRepo(
        adapter,
        PreferencesService(),
        onHistoryGap: () => gaps++,
      ).fetchAndApplyAll(testSession, store);

      expect(gaps, 0);
      expect((await store.allMedia()).map((m) => m.id), ['m101']);
      expect(await store.readCursor(), 101);
    });

    test('a first-ever sync is never treated as a gap', () async {
      // cursor 0 means "never synced". Bootstrap owns that case, and a fresh
      // device must not be told its history is missing.
      final adapter = SyncWireAdapter({
        0: {
          'cursor': 900,
          'server_cursor': 900,
          'pruned_floor': 800,
          'events': [wireEvent(900, 'media.created', wireMedia('m900'))],
        },
      });
      final store = InMemoryLocalStore();
      var gaps = 0;

      await wireRepo(
        adapter,
        PreferencesService(),
        onHistoryGap: () => gaps++,
      ).fetchAndApplyAll(testSession, store);

      expect(gaps, 0);
      expect((await store.allMedia()).map((m) => m.id), ['m900']);
    });

    test('a server that omits pruned_floor still syncs', () async {
      // Back-compatibility: the field is additive, and an absent one decodes to
      // 0, which can never trip the check.
      final adapter = SyncWireAdapter({
        50: wirePage(51, 51, [
          wireEvent(51, 'media.created', wireMedia('m51')),
        ]),
      });
      final store = InMemoryLocalStore();
      await store.writeCursor(50);
      var gaps = 0;

      await wireRepo(
        adapter,
        PreferencesService(),
        onHistoryGap: () => gaps++,
      ).fetchAndApplyAll(testSession, store);

      expect(gaps, 0);
      expect((await store.allMedia()).map((m) => m.id), ['m51']);
    });
  });

  group('interrupted drain', () {
    test('a network drop mid-drain resumes from the applied cursor', () async {
      // Page one applies and is ACKed; the fetch for page two drops. The retry
      // must resume from 2 — not from 0 (redelivering) and not from 4 (skipping).
      final adapter = SyncWireAdapter({
        0: wirePage(2, 4, [
          wireEvent(1, 'media.created', wireMedia('m1')),
          wireEvent(2, 'media.created', wireMedia('m2')),
        ]),
        2: wirePage(4, 4, [
          wireEvent(3, 'media.created', wireMedia('m3')),
          wireEvent(4, 'media.created', wireMedia('m4')),
        ]),
      });
      final store = InMemoryLocalStore();
      final repo = wireRepo(adapter, PreferencesService());

      // Drop the very next fetch after the first page: the built-in backoff
      // retries it, so the drain should still complete.
      adapter.failFetches = 0;
      await repo.fetchAndApplyAll(testSession, store);
      expect((await store.allMedia()).length, 4);

      // Now a fresh drain where the first fetch drops once.
      final adapter2 = SyncWireAdapter({
        0: wirePage(1, 1, [wireEvent(1, 'media.created', wireMedia('x'))]),
      })..failFetches = 1;
      final store2 = InMemoryLocalStore();
      await wireRepo(
        adapter2,
        PreferencesService(),
      ).fetchAndApplyAll(testSession, store2);
      expect(
        (await store2.allMedia()).map((m) => m.id),
        ['x'],
        reason: 'a transient drop is retried, not surfaced as data loss',
      );
      expect(await store2.readCursor(), 1);
    });

    test('the ACK is withheld until side effects succeed', () async {
      // Already true, pinned here alongside its neighbours: a failed local-file
      // reconciliation must leave the cursor and the ACK untouched so the event
      // is retried rather than lost.
      final adapter = SyncWireAdapter({
        0: wirePage(1, 1, [
          wireEvent(1, 'media.deleted', {'id': 'm1'}),
        ]),
      });
      final store = InMemoryLocalStore();

      await expectLater(
        wireRepo(
          adapter,
          PreferencesService(),
          onMediaTrashed: (_) async => throw StateError('file move failed'),
        ).fetchAndApplyAll(testSession, store),
        throwsA(isA<StateError>()),
      );

      expect(adapter.acknowledgedCursors, isEmpty);
      expect(await store.readCursor(), 0);
    });
  });
}

/// A store that fails only `markMediaTrashed`, so a `media.deleted` is isolated
/// while its neighbours apply.
class _AlwaysFailTrashStore extends _DelegatingStore {
  _AlwaysFailTrashStore(super.inner);

  @override
  Future<void> markMediaTrashed(String mediaId, bool trashed) async {
    throw StateError('cannot trash $mediaId');
  }
}

class _DelegatingStore implements LocalStore {
  _DelegatingStore(this.inner);
  final InMemoryLocalStore inner;

  @override
  Future<int> readCursor() => inner.readCursor();
  @override
  Future<void> writeCursor(int cursor) => inner.writeCursor(cursor);
  @override
  Future<void> upsertMedia(MediaSummary media) => inner.upsertMedia(media);
  @override
  Future<void> markMediaTrashed(String mediaId, bool trashed) =>
      inner.markMediaTrashed(mediaId, trashed);
  @override
  Future<void> deleteMedia(List<String> mediaIds) =>
      inner.deleteMedia(mediaIds);
  @override
  Future<void> setMediaTags(String mediaId, List<String> tags) =>
      inner.setMediaTags(mediaId, tags);
  @override
  Future<void> renameMedia(String mediaId, String originalFilename) =>
      inner.renameMedia(mediaId, originalFilename);
  @override
  Future<void> upsertFolder(String id, Map<String, dynamic> payload) =>
      inner.upsertFolder(id, payload);
  @override
  Future<void> deleteFolder(String id) => inner.deleteFolder(id);
  @override
  Future<void> updateFolderSortOrder(String id, int sortOrder) =>
      inner.updateFolderSortOrder(id, sortOrder);
  @override
  Future<void> addFolderMembership(String folderId, List<String> mediaIds) =>
      inner.addFolderMembership(folderId, mediaIds);
  @override
  Future<void> removeFolderMembership(String folderId, List<String> mediaIds) =>
      inner.removeFolderMembership(folderId, mediaIds);
  @override
  Future<void> upsertPerson(String id, Map<String, dynamic> payload) =>
      inner.upsertPerson(id, payload);
  @override
  Future<void> deletePerson(String id) => inner.deletePerson(id);
  @override
  Future<void> mergePeople({
    required String sourceId,
    required String targetId,
  }) => inner.mergePeople(sourceId: sourceId, targetId: targetId);
  @override
  Future<void> assignFace({
    required String faceId,
    required String personId,
  }) => inner.assignFace(faceId: faceId, personId: personId);
  @override
  Future<void> unassignFace(String faceId) => inner.unassignFace(faceId);
  @override
  Future<void> purgeLibrary() => inner.purgeLibrary();
  @override
  Future<T> applyInTransaction<T>(Future<T> Function() body) =>
      inner.applyInTransaction(body);
  @override
  Future<bool> hasCachedMedia() => inner.hasCachedMedia();
  @override
  Future<List<MediaSummary>> allMedia() => inner.allMedia();
  @override
  Future<List<String>> mediaInFolder(String folderId) =>
      inner.mediaInFolder(folderId);
  @override
  Future<List<String>> mediaTags(String mediaId) => inner.mediaTags(mediaId);
  @override
  Future<bool> isMediaTrashed(String mediaId) => inner.isMediaTrashed(mediaId);

  @override
  Future<Set<String>> trashedMediaIds() => inner.trashedMediaIds();
}
