import 'dart:math';

import '../../../core/db/local_store.dart';
import '../../../core/models/bootstrap_data.dart';
import '../../../core/models/sync_changes_page.dart';
import '../../../core/models/sync_event_entry.dart';
import '../../../core/network/api_client.dart';
import '../../../core/storage/preferences_service.dart';
import '../../auth/domain/app_session.dart';
import '../application/delta_replay.dart';

/// Wall-clock supplier — overridable in tests so backoff sleeps don't make
/// the test suite slow. The default uses `Future.delayed` which honours
/// fake-async zones, so most tests don't need to override.
typedef DelayFn = Future<void> Function(Duration);

Future<void> _realDelay(Duration d) => Future<void>.delayed(d);

/// Thrown when the server no longer retains the events this device still needs.
///
/// Replaying forward from a gapped cursor would apply the *surviving* events and
/// silently skip the pruned span, leaving the local store permanently missing
/// those mutations with nothing to indicate it. Recovery is a bootstrap: it
/// reports `full_resync_required` and hands back a safe cursor.
class SyncHistoryGapException implements Exception {
  const SyncHistoryGapException({
    required this.deviceCursor,
    required this.prunedFloor,
  });

  /// Where this device had got to.
  final int deviceCursor;

  /// The oldest event the server still holds for this user.
  final int prunedFloor;

  @override
  String toString() =>
      'SyncHistoryGapException: device cursor $deviceCursor is below the '
      'retained floor $prunedFloor; a bootstrap resync is required';
}

class SyncRepository {
  SyncRepository({
    required ApiClient apiClient,
    required PreferencesService preferencesService,
    void Function(String eventType)? onUnknownEvent,
    void Function(String eventType)? onApplyFailed,
    void Function()? onHistoryGap,
    Future<void> Function(List<String> mediaIds)? onMediaTrashed,
    Future<void> Function(List<String> mediaIds)? onMediaRestored,
    Future<void> Function(List<String> mediaIds)? onMediaDisposed,
    Random? random,
    DelayFn? delay,
  }) : _apiClient = apiClient,
       _preferencesService = preferencesService,
       _onUnknownEvent = onUnknownEvent,
       _onApplyFailed = onApplyFailed,
       _onHistoryGap = onHistoryGap,
       _onMediaTrashed = onMediaTrashed,
       _onMediaRestored = onMediaRestored,
       _onMediaDisposed = onMediaDisposed,
       _random = random ?? Random(),
       _delay = delay ?? _realDelay;

  final ApiClient _apiClient;
  final PreferencesService _preferencesService;
  final void Function(String eventType)? _onUnknownEvent;

  /// Reported when a *known* sync event fails to apply and is isolated (so a
  /// poison event never wedges the drain). Wired to the sync-health signal.
  final void Function(String eventType)? _onApplyFailed;

  /// Reported once when the server's retained floor has passed this device's
  /// cursor. Wired to the sync-health signal so the skew is visible rather than
  /// silent — the drain cannot heal this itself, only a bootstrap can.
  final void Function()? _onHistoryGap;
  final Future<void> Function(List<String> mediaIds)? _onMediaTrashed;
  final Future<void> Function(List<String> mediaIds)? _onMediaRestored;
  final Future<void> Function(List<String> mediaIds)? _onMediaDisposed;
  final Random _random;
  final DelayFn _delay;

  Future<BootstrapData> getBootstrap(AppSession session) {
    return _apiClient.getBootstrap(session);
  }

  /// Cursor-advancing fetch backed by [PreferencesService].
  ///
  /// Use this for read-only views (e.g. the Sync screen's recent-events list)
  /// that don't apply events to a local store. Callers that *do* apply events
  /// must use [fetchAndApplyAll] instead — otherwise a mid-apply failure would
  /// leave the prefs cursor ahead of the store and silently skip the failed
  /// page on the next fetch.
  Future<List<SyncEventEntry>> getSyncChanges(AppSession session) async {
    final page = await fetchNextPage(session);
    return page.events;
  }

  Future<SyncChangesPage> fetchNextPage(AppSession session) async {
    final cursor = await _preferencesService.readSyncCursor();
    final page = await _apiClient.getSyncChanges(session, cursor: cursor);
    if (page.nextCursor > cursor) {
      await _preferencesService.writeSyncCursor(page.nextCursor);
    }
    return page;
  }

  Future<int> currentCursor() => _preferencesService.readSyncCursor();

  Future<void> resetCursor() => _preferencesService.clearSyncCursor();

  /// Drives the full delta-replay loop against [store] as the single source of
  /// truth for the sync cursor.
  ///
  /// Each page fetch is wrapped in jittered exponential backoff (P2-6) so a
  /// transient server hiccup doesn't propagate as a user-visible error and so
  /// many devices reconnecting after a server restart don't stampede the
  /// origin. After 5 consecutive transient failures we give up and rethrow —
  /// a sustained outage should surface to the UI rather than silently retry
  /// forever.
  Future<List<SyncEventEntry>> fetchAndApplyAll(
    AppSession session,
    LocalStore store, {
    int maxPages = 100,
    int pageLimit = 200,
  }) async {
    final replay = DeltaReplay(
      store,
      onUnknown: _onUnknownEvent,
      onApplyFailed: _onApplyFailed,
    );
    final collected = <SyncEventEntry>[];
    for (var i = 0; i < maxPages; i++) {
      final cursor = await store.readCursor();
      final page = await _withBackoff(
        () => _apiClient.getSyncChanges(
          session,
          cursor: cursor,
          limit: pageLimit,
        ),
      );
      // Refuse to replay across a hole. If the server's oldest retained event
      // for this user is already past our cursor, the span between them is gone:
      // applying this page would advance us over those mutations and leave no
      // trace that they were missed. Only a bootstrap can recover, so surface it
      // and stop rather than manufacturing a consistent-looking local store.
      //
      // `> cursor` (not `>= cursor`) matches the bootstrap predicate: the event
      // *at* our cursor is one we already applied, so its removal costs nothing.
      if (cursor > 0 && page.prunedFloor > cursor) {
        _onHistoryGap?.call();
        throw SyncHistoryGapException(
          deviceCursor: cursor,
          prunedFloor: page.prunedFloor,
        );
      }

      if (page.events.isEmpty) break;

      final ApplyPageResult result;
      try {
        // Individual event failures are isolated inside applyPage (it advances
        // the cursor per event and never throws for a single poison event), so
        // reaching this catch means a catastrophic apply error OR a side-effect
        // failure below. Either way we reset the cursor and retry the page — in
        // particular, a failed local file reconciliation must NOT be ACKed, so
        // it is retried rather than leaving a deleted file to resurrect.
        result = await replay.applyPage(page);

        // Side effects fire only for events that ACTUALLY applied — a skipped
        // (isolated) media.deleted must not run local-file side effects.
        final trashedIds = _mediaIdsFor(result.applied, const {
          'media.deleted',
          'media.deleted_batch',
        });
        if (trashedIds.isNotEmpty) {
          await _onMediaTrashed?.call(trashedIds);
        }
        final restoredIds = _mediaIdsFor(result.applied, const {
          'media.restored',
        });
        if (restoredIds.isNotEmpty) {
          await _onMediaRestored?.call(restoredIds);
        }
        final disposedIds = _mediaIdsFor(result.applied, const {
          'media.disposed',
          'trash.emptied',
        });
        if (disposedIds.isNotEmpty) {
          await _onMediaDisposed?.call(disposedIds);
        }
      } catch (_) {
        await store.writeCursor(cursor);
        rethrow;
      }
      await _apiClient.acknowledgeSyncCursor(session, page.nextCursor);
      collected.addAll(result.applied);
      await _preferencesService.writeSyncCursor(page.nextCursor);
    }
    return collected;
  }

  List<String> _mediaIdsFor(List<SyncEventEntry> events, Set<String> types) {
    final ids = <String>{};
    for (final event in events) {
      if (!types.contains(event.eventType)) {
        continue;
      }
      final payload = event.payload is Map<String, dynamic>
          ? event.payload as Map<String, dynamic>
          : const <String, dynamic>{};
      final rawIds = payload['ids'];
      if (rawIds is List) {
        ids.addAll(rawIds.map((e) => e.toString()).where((e) => e.isNotEmpty));
      }
      final rawId = payload['id'];
      if (rawId is String && rawId.isNotEmpty) {
        ids.add(rawId);
      }
    }
    return ids.toList(growable: false);
  }

  Future<T> _withBackoff<T>(Future<T> Function() body) async {
    const maxAttempts = 5;
    var attempt = 0;
    while (true) {
      try {
        return await body();
      } catch (error) {
        if (!ApiClient.isTransientNetworkError(error)) rethrow;
        attempt++;
        if (attempt >= maxAttempts) rethrow;
        await _delay(_jitteredBackoff(attempt));
      }
    }
  }

  /// 200ms × 2^(attempt-1), capped at 2s, ±30% uniform jitter. Reset per
  /// `fetchAndApplyAll` invocation so a recovered call starts at the floor.
  Duration _jitteredBackoff(int attempt) {
    final baseMs = 200 * (1 << (attempt - 1));
    final cappedMs = baseMs > 2000 ? 2000 : baseMs;
    final jitter = (cappedMs * 0.3 * (_random.nextDouble() * 2 - 1)).round();
    final totalMs = cappedMs + jitter;
    return Duration(milliseconds: totalMs > 0 ? totalMs : 1);
  }
}
