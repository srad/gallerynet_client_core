import 'package:dio/dio.dart';
import 'package:uuid/uuid.dart';

import 'package:gallerynet_client_core/core/db/local_store.dart';
import 'package:gallerynet_client_core/core/diagnostics/app_log.dart';
import 'package:gallerynet_client_core/core/models/folder_entry.dart';
import 'package:gallerynet_client_core/core/models/media_view_preferences.dart';
import 'package:gallerynet_client_core/core/models/media_summary.dart';
import 'package:gallerynet_client_core/core/network/api_client.dart';
import 'package:gallerynet_client_core/features/auth/domain/app_session.dart';
import 'package:gallerynet_client_core/features/sync/data/mutation_outbox.dart';
import 'package:gallerynet_client_core/features/library/domain/media_feed_request.dart';

/// Result of a write that may have gone offline. UI code that needs to
/// reflect "queued for later" can switch on this — by default both branches
/// look the same to the user (optimistic local update already applied).
enum WriteOutcome { synced, queued }

/// Repository for media reads + writes.
///
/// Writes apply optimistically to the local store first, then attempt the
/// HTTP call. Transient network failures enqueue the mutation in
/// [MutationOutbox] for replay; 4xx responses roll back the local change so
/// state stays consistent with the server.
class MediaRepository {
  const MediaRepository(
    this._apiClient, {
    LocalStore? localStore,
    MutationOutbox? mutationOutbox,
    Future<void> Function(List<String> mediaIds)? onMediaTrashed,
    Future<void> Function(List<String> mediaIds)? onMediaRestored,
    Future<void> Function(List<String> mediaIds)? onMediaDisposed,
    Future<void> Function(AppSession session)? afterOnlineCommand,
  }) : _localStore = localStore,
       _outbox = mutationOutbox,
       _onMediaTrashed = onMediaTrashed,
       _onMediaRestored = onMediaRestored,
       _onMediaDisposed = onMediaDisposed,
       _afterOnlineCommand = afterOnlineCommand;

  final ApiClient _apiClient;
  final LocalStore? _localStore;
  final MutationOutbox? _outbox;
  final Future<void> Function(List<String> mediaIds)? _onMediaTrashed;
  final Future<void> Function(List<String> mediaIds)? _onMediaRestored;
  final Future<void> Function(List<String> mediaIds)? _onMediaDisposed;
  final Future<void> Function(AppSession session)? _afterOnlineCommand;

  Future<FolderEntry> createFolder(AppSession session, String name) {
    return _apiClient.createFolder(session, name: name);
  }

  Future<void> deleteFolder(AppSession session, String folderId) {
    return _apiClient.deleteFolder(session, folderId);
  }

  Future<void> reorderFolders(AppSession session, List<String> folderIds) {
    return _apiClient.reorderFolders(session, folderIds);
  }

  /// Returns the media feed from the server when possible.
  /// Falls back to the local store only when the network request fails.
  ///
  /// A successful response is written into the store on the way out. Nothing
  /// else populates it with media the device didn't watch being created, so
  /// without this the offline fallback below has almost nothing to serve.
  Future<List<MediaSummary>> fetchMedia(
    AppSession session,
    MediaFeedRequest request,
  ) async {
    try {
      final media = await _apiClient.getMedia(session, request);
      final store = _localStore;
      if (store != null && media.isNotEmpty) {
        await store.applyInTransaction(() async {
          for (final item in media) {
            await store.upsertMedia(item);
          }
        });
      }
      return media;
    } catch (_) {
      final store = _localStore;
      if (store != null) {
        final allLocalMedia = await store.allMedia();
        if (allLocalMedia.isNotEmpty || await store.hasCachedMedia()) {
          return _filterRequest(store, allLocalMedia, request);
        }
      }
      rethrow;
    }
  }

  Future<WriteOutcome> toggleFavorite(
    AppSession session,
    String mediaId,
    bool favorite,
  ) async {
    // Optimistic local update first so the UI doesn't lag the tap.
    final store = _localStore;
    MediaSummary? prior;
    if (store != null) {
      for (final media in await store.allMedia()) {
        if (media.id == mediaId) {
          prior = media;
          await store.upsertMedia(media.copyWith(isFavorite: favorite));
          break;
        }
      }
    }

    final commandId = _newCommandId();
    return _runOrEnqueue(
      session: session,
      kind: MutationKind.favoriteSet,
      attempt: () async {
        await _sendCommand(session, MutationKind.favoriteSet, {
          'media_id': mediaId,
          'favorite': favorite,
        }, commandId: commandId);
      },
      enqueue: () => _enqueue(MutationKind.favoriteSet, {
        'media_id': mediaId,
        'favorite': favorite,
      }, commandId),
      rollback: () async {
        if (prior != null && store != null) {
          await store.upsertMedia(prior);
        }
      },
    );
  }

  Future<WriteOutcome> moveToTrash(AppSession session, String mediaId) async {
    final store = _localStore;
    final wasTrashed = store == null
        ? false
        : (await _isTrashed(store, mediaId));
    await store?.markMediaTrashed(mediaId, true);
    await _onMediaTrashed?.call([mediaId]);

    final commandId = _newCommandId();
    return _runOrEnqueue(
      session: session,
      kind: MutationKind.mediaTrash,
      attempt: () async {
        await _sendCommand(session, MutationKind.mediaTrash, {
          'media_id': mediaId,
        }, commandId: commandId);
      },
      enqueue: () =>
          _enqueue(MutationKind.mediaTrash, {'media_id': mediaId}, commandId),
      rollback: () async {
        if (!wasTrashed) {
          await store?.markMediaTrashed(mediaId, false);
        }
        await _onMediaRestored?.call([mediaId]);
      },
    );
  }

  Future<List<MediaSummary>> fetchTrash(
    AppSession session, {
    int page = 1,
    int limit = 60,
    MediaTypeFilter mediaType = MediaTypeFilter.all,
    bool sortAscending = false,
  }) {
    return _apiClient.getTrashMedia(
      session,
      page: page,
      limit: limit,
      mediaType: mediaType,
      sortAscending: sortAscending,
    );
  }

  Future<List<String>> moveManyToTrash(
    AppSession session,
    List<String> mediaIds,
  ) async {
    final store = _localStore;
    final priorTrashState = <String, bool>{};
    if (store != null) {
      for (final id in mediaIds) {
        priorTrashState[id] = await _isTrashed(store, id);
        await store.markMediaTrashed(id, true);
      }
    }
    await _onMediaTrashed?.call(mediaIds);
    AppLog.i(
      LogChannel.trash,
      'marked ${mediaIds.length} id(s) trashed locally; '
      'sync-folder hook done, sending to server',
    );

    final commandId = _newCommandId();
    final outcome = await _runOrEnqueue(
      session: session,
      kind: MutationKind.mediaTrashBatch,
      attempt: () async {
        await _sendCommand(session, MutationKind.mediaTrashBatch, {
          'media_ids': mediaIds,
        }, commandId: commandId);
      },
      enqueue: () => _enqueue(MutationKind.mediaTrashBatch, {
        'media_ids': mediaIds,
      }, commandId),
      rollback: () async {
        if (store == null) return;
        for (final entry in priorTrashState.entries) {
          if (!entry.value) {
            await store.markMediaTrashed(entry.key, false);
          }
        }
        await _onMediaRestored?.call(mediaIds);
      },
    );
    // Behavioural compatibility: callers expect the list of ids the operation
    // applied to (synced or queued, both count from the UI's perspective).
    return outcome == WriteOutcome.synced || outcome == WriteOutcome.queued
        ? List.of(mediaIds)
        : const [];
  }

  Future<int> restoreFromTrash(
    AppSession session,
    List<String> mediaIds,
  ) async {
    final store = _localStore;
    if (store != null) {
      for (final id in mediaIds) {
        await store.markMediaTrashed(id, false);
      }
    }
    await _onMediaRestored?.call(mediaIds);

    final commandId = _newCommandId();
    try {
      await _sendCommand(session, MutationKind.mediaRestore, {
        'media_ids': mediaIds,
      }, commandId: commandId);
      await _afterOnlineCommand?.call(session);
      return mediaIds.length;
    } catch (error) {
      if (ApiClient.isTransientNetworkError(error)) {
        await _enqueue(MutationKind.mediaRestore, {
          'media_ids': mediaIds,
        }, commandId);
        // Optimistic count: caller asked to restore N, we'll deliver N
        // eventually.
        return mediaIds.length;
      }
      // 4xx — roll back optimistic local state.
      if (store != null) {
        for (final id in mediaIds) {
          await store.markMediaTrashed(id, true);
        }
      }
      await _onMediaTrashed?.call(mediaIds);
      rethrow;
    }
  }

  Future<int> disposeFromTrash(
    AppSession session,
    List<String> mediaIds,
  ) async {
    // Disposal is destructive both locally and on the server. We delete the
    // local copy first; if the server call fails transiently, we re-queue
    // the disposal — but a hard 4xx leaves the local copy gone, which is the
    // user's intent.
    await _localStore?.deleteMedia(mediaIds);
    await _onMediaDisposed?.call(mediaIds);

    final commandId = _newCommandId();
    try {
      await _sendCommand(session, MutationKind.mediaDispose, {
        'media_ids': mediaIds,
      }, commandId: commandId);
      await _afterOnlineCommand?.call(session);
      return mediaIds.length;
    } catch (error) {
      if (ApiClient.isTransientNetworkError(error)) {
        await _enqueue(MutationKind.mediaDispose, {
          'media_ids': mediaIds,
        }, commandId);
        return mediaIds.length;
      }
      rethrow;
    }
  }

  Future<int> emptyTrash(AppSession session) async {
    final commandId = _newCommandId();
    try {
      final result = await _sendCommand(
        session,
        MutationKind.trashEmpty,
        const {},
        commandId: commandId,
      );
      final affectedIds = result.affectedIds;
      if (affectedIds.isNotEmpty) {
        await _localStore?.deleteMedia(affectedIds);
        await _onMediaDisposed?.call(affectedIds);
      }
      await _afterOnlineCommand?.call(session);
      return affectedIds.isNotEmpty ? affectedIds.length : result.applied;
    } catch (error) {
      if (ApiClient.isTransientNetworkError(error)) {
        await _enqueue(MutationKind.trashEmpty, const {}, commandId);
      }
      rethrow;
    }
  }

  Future<WriteOutcome> addMediaToFolder(
    AppSession session,
    String folderId,
    List<String> mediaIds,
  ) async {
    await _localStore?.addFolderMembership(folderId, mediaIds);

    final commandId = _newCommandId();
    return _runOrEnqueue(
      session: session,
      kind: MutationKind.folderAdd,
      attempt: () async {
        await _sendCommand(session, MutationKind.folderAdd, {
          'folder_id': folderId,
          'media_ids': mediaIds,
        }, commandId: commandId);
      },
      enqueue: () => _enqueue(MutationKind.folderAdd, {
        'folder_id': folderId,
        'media_ids': mediaIds,
      }, commandId),
      rollback: () async {
        await _localStore?.removeFolderMembership(folderId, mediaIds);
      },
    );
  }

  Future<List<UploadResult>> uploadFiles(
    AppSession session,
    List<String> filePaths, {
    String? folderId,
    void Function(int completed, int total, String fileName)? onFileComplete,
    void Function(int sentBytes, int totalBytes, String fileName)?
    onSendProgress,
    CancelToken? cancelToken,
  }) {
    return _apiClient.uploadFiles(
      session,
      filePaths,
      folderId: folderId,
      onFileComplete: onFileComplete,
      onSendProgress: onSendProgress,
      cancelToken: cancelToken,
    );
  }

  Future<bool> _isTrashed(LocalStore store, String mediaId) async {
    return store.isMediaTrashed(mediaId);
  }

  Future<SyncCommandResult> _sendCommand(
    AppSession session,
    String kind,
    Map<String, dynamic> payload, {
    required String commandId,
  }) {
    return _apiClient.sendSyncCommand(
      session,
      commandId: commandId,
      kind: kind,
      payload: payload,
    );
  }

  Future<void>? _enqueue(
    String kind,
    Map<String, dynamic> payload,
    String commandId,
  ) {
    final outbox = _outbox;
    if (outbox == null) {
      return null;
    }
    return outbox
        .enqueue(kind, {
          ...payload,
          MutationOutbox.commandIdPayloadKey: commandId,
        })
        .then((_) {});
  }

  Future<WriteOutcome> _runOrEnqueue({
    required AppSession session,
    required String kind,
    required Future<void> Function() attempt,
    required Future<void>? Function() enqueue,
    required Future<void> Function() rollback,
  }) async {
    try {
      await attempt();
    } catch (error, stackTrace) {
      if (ApiClient.isTransientNetworkError(error)) {
        final f = enqueue();
        if (f != null) await f;
        AppLog.i(
          LogChannel.sync,
          '$kind queued for replay (offline); local state kept',
        );
        return WriteOutcome.queued;
      }
      // 4xx (non-auth) — server told us no. Roll back the optimistic local
      // mutation and let the caller surface the error.
      AppLog.e(
        LogChannel.sync,
        '$kind rejected by the server; rolling back the local mutation',
        error: error,
        stackTrace: stackTrace,
      );
      await rollback();
      rethrow;
    }
    // Post-write drain. Failures here don't mean the mutation didn't go
    // through — the server already accepted it — so we deliberately do
    // not re-enqueue. The next sync signal (WS frame, foreground, etc.)
    // will pick up any deltas we missed.
    try {
      await _afterOnlineCommand?.call(session);
    } catch (_) {
      // Swallow — orchestrator already logs.
    }
    return WriteOutcome.synced;
  }

  String _newCommandId() => const Uuid().v4();

  Future<List<MediaSummary>> _filterRequest(
    LocalStore store,
    List<MediaSummary> media,
    MediaFeedRequest request,
  ) async {
    var filtered = media;
    if (request.folderId != null) {
      final folderMediaIds = (await store.mediaInFolder(
        request.folderId!,
      )).toSet();
      filtered = filtered
          .where((item) => folderMediaIds.contains(item.id))
          .toList(growable: false);
    }
    if (request.favoritesOnly) {
      filtered = filtered.where((m) => m.isFavorite).toList(growable: false);
    }
    filtered = switch (request.mediaType) {
      MediaTypeFilter.all => filtered,
      MediaTypeFilter.photos =>
        filtered.where((media) => media.isImage).toList(growable: false),
      MediaTypeFilter.videos =>
        filtered.where((media) => media.isVideo).toList(growable: false),
    };

    final sorted = filtered.toList();
    int compare(MediaSummary left, MediaSummary right) {
      final comparison = switch (request.sortBy) {
        MediaSortField.date => left.originalDate.compareTo(right.originalDate),
        MediaSortField.size => left.sizeBytes.compareTo(right.sizeBytes),
      };
      return request.sortAscending ? comparison : -comparison;
    }

    sorted.sort(compare);
    return sorted;
  }
}
