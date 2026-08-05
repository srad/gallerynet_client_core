import 'dart:math';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gallerynet_client_core/core/db/in_memory_local_store.dart';
import 'package:gallerynet_client_core/core/models/media_summary.dart';
import 'package:gallerynet_client_core/core/models/sync_changes_page.dart';
import 'package:gallerynet_client_core/core/models/sync_event_entry.dart';
import 'package:gallerynet_client_core/core/network/api_client.dart';
import 'package:gallerynet_client_core/core/storage/preferences_service.dart';
import 'package:gallerynet_client_core/features/sync/data/sync_repository.dart';
import 'package:gallerynet_client_core/features/auth/domain/app_session.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:gallerynet_client_core/testing.dart';

class _FakeApiClient extends ApiClient {
  _FakeApiClient(this.pages);

  final List<SyncChangesPage> pages;
  final List<int> cursorsRequested = [];
  final List<int> acknowledgedCursors = [];
  int _index = 0;

  @override
  Future<SyncChangesPage> getSyncChanges(
    AppSession session, {
    int cursor = 0,
    int limit = 200,
  }) async {
    cursorsRequested.add(cursor);
    final page = pages[_index];
    if (cursor >= page.nextCursor) {
      return SyncChangesPage(
        events: const [],
        nextCursor: cursor,
        serverCursor: cursor,
      );
    }
    if (_index < pages.length - 1) _index++;
    return page;
  }

  @override
  Future<int> acknowledgeSyncCursor(AppSession session, int cursor) async {
    acknowledgedCursors.add(cursor);
    return cursor;
  }
}

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues(<String, Object>{});
  });

  test('fetchNextPage advances and persists the sync cursor', () async {
    final prefs = PreferencesService();
    final epoch = DateTime.fromMillisecondsSinceEpoch(0);
    final api = _FakeApiClient([
      SyncChangesPage(
        events: [
          SyncEventEntry(
            id: 1,
            eventType: 'media.created',
            createdAt: epoch,
            payload: null,
          ),
        ],
        nextCursor: 1,
        serverCursor: 3,
      ),
      SyncChangesPage(
        events: [
          SyncEventEntry(
            id: 2,
            eventType: 'media.updated',
            createdAt: epoch,
            payload: null,
          ),
          SyncEventEntry(
            id: 3,
            eventType: 'media.deleted',
            createdAt: epoch,
            payload: null,
          ),
        ],
        nextCursor: 3,
        serverCursor: 3,
      ),
    ]);
    final repo = SyncRepository(apiClient: api, preferencesService: prefs);

    expect(await repo.currentCursor(), 0);

    final first = await repo.fetchNextPage(testSession);
    expect(first.nextCursor, 1);
    expect(await repo.currentCursor(), 1);

    final second = await repo.fetchNextPage(testSession);
    expect(second.events.length, 2);
    expect(await repo.currentCursor(), 3);

    expect(api.cursorsRequested, [0, 1]);

    await repo.resetCursor();
    expect(await repo.currentCursor(), 0);
  });

  test(
    'a poison event is isolated: the page still drains, the cursor advances, '
    'the failure is reported, and the same page is never re-fetched forever',
    () async {
      final prefs = PreferencesService();
      final epoch = DateTime.fromMillisecondsSinceEpoch(0, isUtc: true);
      final mediaPayload = {
        'id': 'm1',
        'filename': 'ab/cd/m1.jpg',
        'original_filename': 'IMG.jpg',
        'media_type': 'image',
        'uploaded_at': '2026-04-20T09:00:00Z',
        'original_date': '2026-04-20T08:00:00Z',
        'size_bytes': 1024,
        'is_favorite': false,
      };
      final api = _FakeApiClient([
        SyncChangesPage(
          events: [
            SyncEventEntry(
              id: 1,
              eventType: 'media.created',
              createdAt: epoch,
              payload: mediaPayload,
            ),
            SyncEventEntry(
              id: 2,
              eventType: 'media.created',
              createdAt: epoch,
              payload: mediaPayload,
            ),
          ],
          nextCursor: 2,
          serverCursor: 2,
        ),
      ]);
      // Fails on the SECOND upsert, so event 1 applies and event 2 is the
      // poison that must be isolated (not roll the whole page back).
      final store = _ExplodingStore();
      final failures = <String>[];
      final repo = SyncRepository(
        apiClient: api,
        preferencesService: prefs,
        onApplyFailed: failures.add,
      );

      // Does NOT throw — a single poison event is isolated, never fatal.
      final applied = await repo.fetchAndApplyAll(testSession, store);

      // Event 1 applied and persists; event 2 was isolated.
      expect(applied.map((e) => e.id), [1]);
      expect((await store.allMedia()).map((m) => m.id), ['m1']);
      // Never wedge: the cursor advanced PAST the poison event, both locally
      // and in prefs, and the server was ACKed to the page's end.
      expect(await store.readCursor(), 2);
      expect(await prefs.readSyncCursor(), 2);
      expect(api.acknowledgedCursors, [2]);
      // The isolated event is surfaced to the sync-health signal, not silent.
      expect(failures, ['media.created']);
      // First drain requested cursor 0 then, after advancing, 2 (empty tail).
      expect(api.cursorsRequested, [0, 2]);

      // A subsequent drain resumes from the ADVANCED cursor — it must NOT
      // re-fetch cursor 0 and re-fail on the same poison page forever.
      await repo.fetchAndApplyAll(testSession, store);
      expect(
        api.cursorsRequested,
        [0, 2, 2],
        reason:
            'resumed past the isolated page; the poison page is never '
            're-requested',
      );
    },
  );

  test('fetchAndApplyAll reconciles trash events before ACK', () async {
    final prefs = PreferencesService();
    final epoch = DateTime.fromMillisecondsSinceEpoch(0, isUtc: true);
    final api = _FakeApiClient([
      SyncChangesPage(
        events: [
          SyncEventEntry(
            id: 1,
            eventType: 'media.deleted',
            createdAt: epoch,
            payload: {'id': 'm1'},
          ),
          SyncEventEntry(
            id: 2,
            eventType: 'media.restored',
            createdAt: epoch,
            payload: {
              'ids': ['m2'],
            },
          ),
          SyncEventEntry(
            id: 3,
            eventType: 'trash.emptied',
            createdAt: epoch,
            payload: {
              'ids': ['m3'],
            },
          ),
        ],
        nextCursor: 3,
        serverCursor: 3,
      ),
    ]);
    final trashed = <String>[];
    final restored = <String>[];
    final disposed = <String>[];
    final repo = SyncRepository(
      apiClient: api,
      preferencesService: prefs,
      onMediaTrashed: (ids) async => trashed.addAll(ids),
      onMediaRestored: (ids) async => restored.addAll(ids),
      onMediaDisposed: (ids) async => disposed.addAll(ids),
    );

    await repo.fetchAndApplyAll(testSession, InMemoryLocalStore());

    expect(trashed, ['m1']);
    expect(restored, ['m2']);
    expect(disposed, ['m3']);
    expect(api.acknowledgedCursors, [3]);
  });

  test(
    'fetchAndApplyAll does not ACK when file reconciliation fails',
    () async {
      final prefs = PreferencesService();
      final epoch = DateTime.fromMillisecondsSinceEpoch(0, isUtc: true);
      final api = _FakeApiClient([
        SyncChangesPage(
          events: [
            SyncEventEntry(
              id: 1,
              eventType: 'media.deleted',
              createdAt: epoch,
              payload: {'id': 'm1'},
            ),
          ],
          nextCursor: 1,
          serverCursor: 1,
        ),
      ]);
      final store = InMemoryLocalStore();
      final repo = SyncRepository(
        apiClient: api,
        preferencesService: prefs,
        onMediaTrashed: (_) async => throw StateError('file move failed'),
      );

      await expectLater(
        repo.fetchAndApplyAll(testSession, store),
        throwsA(isA<StateError>()),
      );

      expect(api.acknowledgedCursors, isEmpty);
      expect(await store.readCursor(), 0);
      expect(await prefs.readSyncCursor(), 0);
    },
  );

  group('Phase F backoff', () {
    test('fetchAndApplyAll retries transient failures', () async {
      SharedPreferences.setMockInitialValues(<String, Object>{});
      final api = _FlakyApiClient(
        transientFailures: 3,
        eventualPage: SyncChangesPage(
          events: const [],
          nextCursor: 0,
          serverCursor: 0,
        ),
      );
      final repo = SyncRepository(
        apiClient: api,
        preferencesService: PreferencesService(),
        delay: (_) async {},
        random: Random(42),
      );

      await repo.fetchAndApplyAll(testSession, InMemoryLocalStore());

      expect(api.calls, 4, reason: '3 transient failures + 1 success');
    });

    test('fetchAndApplyAll rethrows after the retry cap', () async {
      SharedPreferences.setMockInitialValues(<String, Object>{});
      final api = _FlakyApiClient(
        transientFailures: 99,
        eventualPage: SyncChangesPage(
          events: const [],
          nextCursor: 0,
          serverCursor: 0,
        ),
      );
      final repo = SyncRepository(
        apiClient: api,
        preferencesService: PreferencesService(),
        delay: (_) async {},
      );

      await expectLater(
        repo.fetchAndApplyAll(testSession, InMemoryLocalStore()),
        throwsA(isA<DioException>()),
      );
      expect(api.calls, 5, reason: '5 attempts then give up');
    });
  });
}

class _ExplodingStore extends InMemoryLocalStore {
  bool armed = true;
  int _upserts = 0;

  @override
  Future<void> upsertMedia(MediaSummary media) async {
    _upserts++;
    if (armed && _upserts >= 2) {
      throw StateError('boom');
    }
    await super.upsertMedia(media);
  }
}

DioException _transient500() {
  return DioException(
    requestOptions: RequestOptions(path: '/api/mobile/sync/changes'),
    response: Response(
      requestOptions: RequestOptions(path: '/api/mobile/sync/changes'),
      statusCode: 503,
    ),
  );
}

class _FlakyApiClient extends ApiClient {
  _FlakyApiClient({
    required this.transientFailures,
    required this.eventualPage,
  });
  int transientFailures;
  final SyncChangesPage eventualPage;
  int calls = 0;
  final List<int> acknowledgedCursors = [];

  @override
  Future<SyncChangesPage> getSyncChanges(
    AppSession session, {
    int cursor = 0,
    int limit = 200,
  }) async {
    calls++;
    if (transientFailures > 0) {
      transientFailures--;
      throw _transient500();
    }
    return eventualPage;
  }

  @override
  Future<int> acknowledgeSyncCursor(AppSession session, int cursor) async {
    acknowledgedCursors.add(cursor);
    return cursor;
  }
}
