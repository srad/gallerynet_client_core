import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gallerynet_client_core/core/db/in_memory_local_store.dart';
import 'package:gallerynet_client_core/core/models/media_summary.dart';
import 'package:gallerynet_client_core/core/models/media_view_preferences.dart';
import 'package:gallerynet_client_core/core/network/api_client.dart';
import 'package:gallerynet_client_core/features/auth/domain/app_session.dart';
import 'package:gallerynet_client_core/features/library/data/media_repository.dart';
import 'package:gallerynet_client_core/features/library/domain/media_feed_request.dart';
import 'package:gallerynet_client_core/features/sync/data/mutation_outbox.dart';

import 'package:gallerynet_client_core/testing.dart';

class _FakeApiClient extends ApiClient {
  _FakeApiClient(this.response, {this.getMediaError});

  final List<MediaSummary> response;
  final Object? getMediaError;
  final List<MediaSummary> trashResponse = const [];
  int getMediaCalls = 0;
  int toggleFavoriteCalls = 0;
  int deleteMediaCalls = 0;
  int getTrashCalls = 0;
  int restoreTrashCalls = 0;
  int disposeTrashCalls = 0;
  final List<({String kind, Map<String, dynamic> payload, String commandId})>
  syncCommands = [];

  @override
  Future<List<MediaSummary>> getMedia(
    AppSession session,
    MediaFeedRequest request,
  ) async {
    getMediaCalls++;
    if (getMediaError != null) {
      throw getMediaError!;
    }
    return response;
  }

  @override
  Future<void> toggleFavorite(
    AppSession session,
    String mediaId,
    bool favorite,
  ) async {
    toggleFavoriteCalls++;
  }

  @override
  Future<void> deleteMedia(AppSession session, String mediaId) async {
    deleteMediaCalls++;
  }

  @override
  Future<List<MediaSummary>> getTrashMedia(
    AppSession session, {
    int page = 1,
    int limit = 60,
    MediaTypeFilter mediaType = MediaTypeFilter.all,
    bool sortAscending = false,
  }) async {
    getTrashCalls++;
    return trashResponse;
  }

  @override
  Future<int> restoreTrashMedia(
    AppSession session,
    List<String> mediaIds,
  ) async {
    restoreTrashCalls++;
    return mediaIds.length;
  }

  @override
  Future<int> disposeTrashMedia(
    AppSession session,
    List<String> mediaIds,
  ) async {
    disposeTrashCalls++;
    return mediaIds.length;
  }

  @override
  Future<SyncCommandResult> sendSyncCommand(
    AppSession session, {
    required String commandId,
    required String kind,
    required Map<String, dynamic> payload,
  }) async {
    syncCommands.add((kind: kind, payload: payload, commandId: commandId));
    switch (kind) {
      case MutationKind.favoriteSet:
        toggleFavoriteCalls++;
        break;
      case MutationKind.mediaTrash:
        deleteMediaCalls++;
        break;
      case MutationKind.mediaRestore:
        restoreTrashCalls++;
        break;
      case MutationKind.mediaDispose:
        disposeTrashCalls++;
        break;
    }
    final affectedIds = kind == MutationKind.mediaTrash
        ? [payload['media_id'].toString()]
        : {
            MutationKind.mediaTrashBatch,
            MutationKind.mediaRestore,
            MutationKind.mediaDispose,
          }.contains(kind)
        ? (payload['media_ids'] as List).map((id) => id.toString()).toList()
        : kind == MutationKind.trashEmpty
        ? ['trash-1', 'trash-2']
        : <String>[];
    return SyncCommandResult(cursor: 1, applied: 1, affectedIds: affectedIds);
  }
}

void main() {
  test('prefers network media even when LocalStore has data', () async {
    final store = InMemoryLocalStore();
    await store.upsertMedia(buildMedia(id: 'local-1'));
    await store.upsertMedia(buildMedia(id: 'local-2', isFavorite: true));

    final api = _FakeApiClient([buildMedia(id: 'from-net')]);
    final repo = MediaRepository(api, localStore: store);

    final result = await repo.fetchMedia(testSession, const MediaFeedRequest());

    expect(result.map((m) => m.id).toList(), ['from-net']);
    expect(api.getMediaCalls, 1);
  });

  test(
    'caches the fetched feed so a later offline read can serve it',
    () async {
      // Nothing else writes media the device didn't watch being created, so
      // without this the offline fallback has nothing to fall back to.
      final store = InMemoryLocalStore();
      final api = _FakeApiClient([
        buildMedia(id: 'from-net-1'),
        buildMedia(id: 'from-net-2'),
      ]);
      final repo = MediaRepository(api, localStore: store);

      await repo.fetchMedia(testSession, const MediaFeedRequest());
      expect((await store.allMedia()).map((m) => m.id).toSet(), {
        'from-net-1',
        'from-net-2',
      });

      final offlineApi = _FakeApiClient(
        const [],
        getMediaError: Exception('offline'),
      );
      final offlineRepo = MediaRepository(offlineApi, localStore: store);
      final offlineResult = await offlineRepo.fetchMedia(
        testSession,
        const MediaFeedRequest(),
      );

      expect(offlineResult.map((m) => m.id).toSet(), {
        'from-net-1',
        'from-net-2',
      });
    },
  );

  test('caching the feed does not resurrect locally trashed media', () async {
    final store = InMemoryLocalStore();
    final api = _FakeApiClient([buildMedia(id: 'from-net')]);
    final repo = MediaRepository(api, localStore: store);

    await repo.fetchMedia(testSession, const MediaFeedRequest());
    await store.markMediaTrashed('from-net', true);

    expect(await store.trashedMediaIds(), {'from-net'});
    expect(await store.allMedia(), isEmpty);
  });

  test('falls back to LocalStore when the network request fails', () async {
    final store = InMemoryLocalStore();
    await store.upsertMedia(buildMedia(id: 'local-1'));
    await store.upsertMedia(buildMedia(id: 'local-2', isFavorite: true));

    final api = _FakeApiClient(const [], getMediaError: Exception('offline'));
    final repo = MediaRepository(api, localStore: store);

    final result = await repo.fetchMedia(testSession, const MediaFeedRequest());

    expect(result.map((m) => m.id).toSet(), {'local-1', 'local-2'});
    expect(api.getMediaCalls, 1);
  });

  test('falls back to the network when LocalStore is empty', () async {
    final store = InMemoryLocalStore();
    final api = _FakeApiClient([buildMedia(id: 'from-net')]);
    final repo = MediaRepository(api, localStore: store);

    final result = await repo.fetchMedia(testSession, const MediaFeedRequest());

    expect(result.single.id, 'from-net');
    expect(api.getMediaCalls, 1);
  });

  test('falls back to the network when no LocalStore is wired in', () async {
    final api = _FakeApiClient([buildMedia(id: 'from-net')]);
    final repo = MediaRepository(api);

    final result = await repo.fetchMedia(testSession, const MediaFeedRequest());

    expect(result.single.id, 'from-net');
    expect(api.getMediaCalls, 1);
  });

  test('applies favoritesOnly filter against LocalStore fallback', () async {
    final store = InMemoryLocalStore();
    await store.upsertMedia(buildMedia(id: 'plain'));
    await store.upsertMedia(buildMedia(id: 'star', isFavorite: true));

    final api = _FakeApiClient(const [], getMediaError: Exception('offline'));
    final repo = MediaRepository(api, localStore: store);

    final result = await repo.fetchMedia(
      testSession,
      const MediaFeedRequest(favoritesOnly: true),
    );

    expect(result.single.id, 'star');
    expect(api.getMediaCalls, 1);
  });

  test(
    'applies folder, mediaType, and sort controls against LocalStore fallback',
    () async {
      final store = InMemoryLocalStore();
      await store.upsertMedia(
        MediaSummary(
          id: 'photo-large',
          filename: 'ab/cd/photo-large.jpg',
          originalFilename: 'photo-large.jpg',
          mediaType: 'image',
          uploadedAt: DateTime.parse('2026-04-20T12:00:00Z'),
          originalDate: DateTime.parse('2026-04-18T12:00:00Z'),
          sizeBytes: 5000,
          isFavorite: false,
        ),
      );
      await store.upsertMedia(
        MediaSummary(
          id: 'photo-small',
          filename: 'ab/cd/photo-small.jpg',
          originalFilename: 'photo-small.jpg',
          mediaType: 'image',
          uploadedAt: DateTime.parse('2026-04-20T12:00:00Z'),
          originalDate: DateTime.parse('2026-04-19T12:00:00Z'),
          sizeBytes: 1000,
          isFavorite: false,
        ),
      );
      await store.upsertMedia(
        MediaSummary(
          id: 'video-1',
          filename: 'ab/cd/video-1.mp4',
          originalFilename: 'video-1.mp4',
          mediaType: 'video',
          uploadedAt: DateTime.parse('2026-04-20T12:00:00Z'),
          originalDate: DateTime.parse('2026-04-20T12:00:00Z'),
          sizeBytes: 3000,
          isFavorite: false,
        ),
      );
      await store.addFolderMembership('folder-1', [
        'photo-large',
        'photo-small',
        'video-1',
      ]);

      final api = _FakeApiClient(const [], getMediaError: Exception('offline'));
      final repo = MediaRepository(api, localStore: store);

      final result = await repo.fetchMedia(
        testSession,
        const MediaFeedRequest(
          folderId: 'folder-1',
          mediaType: MediaTypeFilter.photos,
          sortBy: MediaSortField.size,
          sortAscending: true,
        ),
      );

      expect(result.map((item) => item.id).toList(), [
        'photo-small',
        'photo-large',
      ]);
      expect(api.getMediaCalls, 1);
    },
  );

  test(
    'toggleFavorite updates LocalStore so fallback favorites stay in sync',
    () async {
      final store = InMemoryLocalStore();
      await store.upsertMedia(buildMedia(id: 'fav-1'));

      final api = _FakeApiClient(const [], getMediaError: Exception('offline'));
      final repo = MediaRepository(api, localStore: store);

      await repo.toggleFavorite(testSession, 'fav-1', true);
      final favorites = await repo.fetchMedia(
        testSession,
        const MediaFeedRequest(favoritesOnly: true),
      );

      expect(api.toggleFavoriteCalls, 1);
      expect(favorites.single.id, 'fav-1');
      expect(favorites.single.isFavorite, isTrue);
    },
  );

  test(
    'moveToTrash marks LocalStore so fallback media hides the deleted item',
    () async {
      final store = InMemoryLocalStore();
      await store.upsertMedia(buildMedia(id: 'trash-1'));

      final api = _FakeApiClient(const [], getMediaError: Exception('offline'));
      final repo = MediaRepository(api, localStore: store);

      await repo.moveToTrash(testSession, 'trash-1');
      final remaining = await repo.fetchMedia(
        testSession,
        const MediaFeedRequest(),
      );

      expect(api.deleteMediaCalls, 1);
      expect(store.isTrashed('trash-1'), isTrue);
      expect(remaining, isEmpty);
    },
  );

  test(
    'moveToTrash leaves other items visible in LocalStore fallback',
    () async {
      final store = InMemoryLocalStore();
      await store.upsertMedia(buildMedia(id: 'keep-1'));
      await store.upsertMedia(buildMedia(id: 'keep-2'));
      await store.upsertMedia(buildMedia(id: 'trash-1'));

      final api = _FakeApiClient(const [], getMediaError: Exception('offline'));
      final repo = MediaRepository(api, localStore: store);

      await repo.moveToTrash(testSession, 'trash-1');
      final remaining = await repo.fetchMedia(
        testSession,
        const MediaFeedRequest(),
      );

      expect(remaining.map((m) => m.id).toSet(), {'keep-1', 'keep-2'});
    },
  );

  test(
    'moveToTrash updates sync folder and drains sync after online command',
    () async {
      final store = InMemoryLocalStore();
      await store.upsertMedia(buildMedia(id: 'trash-1'));

      final api = _FakeApiClient(const [], getMediaError: Exception('offline'));
      final trashed = <String>[];
      var drains = 0;
      final repo = MediaRepository(
        api,
        localStore: store,
        onMediaTrashed: (ids) async => trashed.addAll(ids),
        afterOnlineCommand: (_) async => drains++,
      );

      await repo.moveToTrash(testSession, 'trash-1');

      expect(trashed, ['trash-1']);
      expect(drains, 1);
      expect(api.syncCommands.single.commandId, isNotEmpty);
    },
  );

  test('moveToTrash surfaces a 409 (rolls back the optimistic trash, no retry, '
      'no queue)', () async {
    // Phase 1 removed the sync_required gate, so a 409 is no longer a
    // "sync then retry" signal for an online command — it is a hard reject:
    // roll back the optimistic local trash and rethrow, never draining or
    // enqueuing.
    final store = InMemoryLocalStore();
    await store.upsertMedia(buildMedia(id: 'trash-1'));

    final api = _ThrowingApiClient(
      DioException(
        requestOptions: RequestOptions(path: '/api/mobile/sync/commands'),
        response: Response<Map<String, dynamic>>(
          requestOptions: RequestOptions(path: '/api/mobile/sync/commands'),
          statusCode: 409,
          data: const {'error': 'sync_required'},
        ),
      ),
    );
    final outbox = _FakeOutbox();
    var drains = 0;
    final repo = MediaRepository(
      api,
      localStore: store,
      mutationOutbox: outbox,
      afterOnlineCommand: (_) async => drains++,
    );

    await expectLater(
      repo.moveToTrash(testSession, 'trash-1'),
      throwsA(isA<DioException>()),
    );

    expect(drains, 0, reason: 'no sync-then-retry drain');
    expect(outbox.enqueued, isEmpty, reason: '409 is permanent, not queued');
    expect(
      store.isTrashed('trash-1'),
      isFalse,
      reason: 'optimistic trash rolled back',
    );
  });

  test(
    'restoreFromTrash clears LocalStore trash state so fallback media shows the item again',
    () async {
      final store = InMemoryLocalStore();
      await store.upsertMedia(buildMedia(id: 'trash-1'));
      await store.markMediaTrashed('trash-1', true);

      final api = _FakeApiClient(const [], getMediaError: Exception('offline'));
      final repo = MediaRepository(api, localStore: store);

      await repo.restoreFromTrash(testSession, ['trash-1']);
      final remaining = await repo.fetchMedia(
        testSession,
        const MediaFeedRequest(),
      );

      expect(api.restoreTrashCalls, 1);
      expect(store.isTrashed('trash-1'), isFalse);
      expect(remaining.single.id, 'trash-1');
    },
  );

  test('disposeFromTrash removes the item from LocalStore entirely', () async {
    final store = InMemoryLocalStore();
    await store.upsertMedia(buildMedia(id: 'trash-1'));
    await store.markMediaTrashed('trash-1', true);

    final api = _FakeApiClient(const [], getMediaError: Exception('offline'));
    final repo = MediaRepository(api, localStore: store);

    await repo.disposeFromTrash(testSession, ['trash-1']);

    expect(api.disposeTrashCalls, 1);
    expect(store.isTrashed('trash-1'), isFalse);
    expect(await store.allMedia(), isEmpty);
    expect(await store.hasCachedMedia(), isFalse);
  });

  test(
    'emptyTrash uses sync command and disposes returned affected ids',
    () async {
      final store = InMemoryLocalStore();
      await store.upsertMedia(buildMedia(id: 'trash-1'));
      await store.upsertMedia(buildMedia(id: 'trash-2'));
      await store.markMediaTrashed('trash-1', true);
      await store.markMediaTrashed('trash-2', true);

      final api = _FakeApiClient(const [], getMediaError: Exception('offline'));
      final disposed = <String>[];
      final repo = MediaRepository(
        api,
        localStore: store,
        onMediaDisposed: (ids) async => disposed.addAll(ids),
      );

      final count = await repo.emptyTrash(testSession);

      expect(count, 2);
      expect(api.syncCommands.single.kind, MutationKind.trashEmpty);
      expect(disposed, ['trash-1', 'trash-2']);
      expect(await store.hasCachedMedia(), isFalse);
    },
  );

  group('offline writes (Phase E)', () {
    test(
      'transient toggleFavorite update lands locally and enqueues for replay',
      () async {
        final store = InMemoryLocalStore();
        await store.upsertMedia(buildMedia(id: 'm1', isFavorite: false));

        final api = _ThrowingApiClient(
          DioException(
            requestOptions: RequestOptions(path: '/api/media/m1/favorite'),
            response: Response(
              requestOptions: RequestOptions(path: '/api/media/m1/favorite'),
              statusCode: 503,
            ),
          ),
        );
        final outbox = _FakeOutbox();
        final repo = MediaRepository(
          api,
          localStore: store,
          mutationOutbox: outbox,
        );

        final outcome = await repo.toggleFavorite(testSession, 'm1', true);

        expect(outcome, WriteOutcome.queued);
        // Optimistic local update preserved.
        expect((await store.allMedia()).single.isFavorite, isTrue);
        // Outbox got a row keyed by mutation kind.
        expect(outbox.enqueued, hasLength(1));
        expect(outbox.enqueued.single.kind, MutationKind.favoriteSet);
        expect(outbox.enqueued.single.payload['media_id'], 'm1');
        expect(outbox.enqueued.single.payload['favorite'], isTrue);
        expect(
          outbox.enqueued.single.payload[MutationOutbox.commandIdPayloadKey],
          isA<String>(),
        );
      },
    );

    test(
      '4xx toggleFavorite rolls back the optimistic local mutation',
      () async {
        final store = InMemoryLocalStore();
        await store.upsertMedia(buildMedia(id: 'm1', isFavorite: false));

        final api = _ThrowingApiClient(
          DioException(
            requestOptions: RequestOptions(path: '/api/media/m1/favorite'),
            response: Response(
              requestOptions: RequestOptions(path: '/api/media/m1/favorite'),
              statusCode: 400,
            ),
          ),
        );
        final outbox = _FakeOutbox();
        final repo = MediaRepository(
          api,
          localStore: store,
          mutationOutbox: outbox,
        );

        await expectLater(
          repo.toggleFavorite(testSession, 'm1', true),
          throwsA(isA<DioException>()),
        );

        expect(
          (await store.allMedia()).single.isFavorite,
          isFalse,
          reason: 'server said no — local state must match',
        );
        expect(
          outbox.enqueued,
          isEmpty,
          reason: '4xx is permanent, no retry queued',
        );
      },
    );

    test('a transient afterOnlineCommand failure does not re-queue an '
        'already-sent mutation', () async {
      // Setup: the trash command itself succeeds against the server, but
      // the post-write sync drain throws a transient (5xx) error. The
      // mutation must NOT end up in the outbox — the server already
      // accepted it; re-queueing would send a duplicate.
      final store = InMemoryLocalStore();
      await store.upsertMedia(buildMedia(id: 'media-1'));

      final api = _FakeApiClient(const []);
      final outbox = _FakeOutbox();
      final repo = MediaRepository(
        api,
        localStore: store,
        mutationOutbox: outbox,
        afterOnlineCommand: (_) async {
          throw DioException(
            requestOptions: RequestOptions(path: '/api/mobile/sync'),
            response: Response<dynamic>(
              requestOptions: RequestOptions(path: '/api/mobile/sync'),
              statusCode: 503,
            ),
            type: DioExceptionType.badResponse,
          );
        },
      );

      final outcome = await repo.moveToTrash(testSession, 'media-1');

      expect(
        outcome,
        WriteOutcome.synced,
        reason: 'send succeeded, so the outcome is synced',
      );
      expect(
        outbox.enqueued,
        isEmpty,
        reason:
            'attempt() succeeded; only post-attempt drain failed. '
            'Re-queueing would dispatch the same mutation twice.',
      );
      expect(api.syncCommands.single.kind, MutationKind.mediaTrash);
    });

    test('wasTrashed reflects real local state for items not yet in the store '
        '(does not skip rollback for fresh items)', () async {
      // Repro for the previous _isTrashed false-positive bug: an item
      // exists on the server but isn't in the local store yet. When
      // moveToTrash optimistically marks it trashed and then the server
      // rejects with a 4xx, the rollback must clear the trashed flag
      // because the item was never trashed before.
      final store = InMemoryLocalStore();
      // Note: media-1 is NOT pre-upserted into the store — simulating
      // the "viewed from server feed but not cached locally" case.

      final api = _ThrowingApiClient(
        DioException(
          requestOptions: RequestOptions(path: '/api/mobile/sync/commands'),
          response: Response<dynamic>(
            requestOptions: RequestOptions(path: '/api/mobile/sync/commands'),
            statusCode: 422,
            data: const {'error': 'invalid_id'},
          ),
          type: DioExceptionType.badResponse,
        ),
      );
      final repo = MediaRepository(api, localStore: store);

      await expectLater(
        () => repo.moveToTrash(testSession, 'media-1'),
        throwsA(isA<DioException>()),
      );

      expect(
        store.isTrashed('media-1'),
        isFalse,
        reason:
            'rollback must untrash since the item was not previously '
            'trashed locally',
      );
    });
  });
}

/// Throws a fixed exception from every mutation entry-point. Used to drive
/// the transient/permanent error branches without hitting the network.
class _ThrowingApiClient extends ApiClient {
  _ThrowingApiClient(this.error);
  final Object error;

  @override
  Future<void> toggleFavorite(
    AppSession session,
    String mediaId,
    bool favorite,
  ) async {
    throw error;
  }

  @override
  Future<void> deleteMedia(AppSession session, String mediaId) async {
    throw error;
  }

  @override
  Future<void> addMediaToFolder(
    AppSession session,
    String folderId,
    List<String> mediaIds,
  ) async {
    throw error;
  }

  @override
  Future<SyncCommandResult> sendSyncCommand(
    AppSession session, {
    required String commandId,
    required String kind,
    required Map<String, dynamic> payload,
  }) async {
    throw error;
  }
}

/// In-memory stand-in for [MutationOutbox]. The production class wraps
/// Drift; tests just need to observe `enqueue` calls.
class _FakeOutbox implements MutationOutbox {
  final List<({String kind, Map<String, dynamic> payload})> enqueued = [];

  @override
  Future<int> enqueue(String kind, Map<String, dynamic> payload) async {
    enqueued.add((kind: kind, payload: payload));
    return enqueued.length;
  }

  @override
  noSuchMethod(Invocation invocation) =>
      throw UnimplementedError('${invocation.memberName} not stubbed');
}
