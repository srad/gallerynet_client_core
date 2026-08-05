import 'dart:async';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';

import '../../../core/db/local_store.dart';
import '../../../core/diagnostics/app_log.dart';
import '../../../core/network/mobile_ws_client.dart';
import '../../auth/domain/app_session.dart';
import 'outbox_flusher.dart';
import '../data/sync_repository.dart';

/// What the orchestrator is doing and how the last attempt went — the half of
/// the connection picture the WebSocket link state cannot show (a live socket
/// says nothing about whether the last drain actually succeeded).
@immutable
class SyncRunState {
  const SyncRunState({this.draining = false, this.lastSyncAt, this.lastError});

  /// A drain (server fetch and/or outbox flush) is in flight.
  final bool draining;

  /// When the last drain last applied server events without throwing.
  final DateTime? lastSyncAt;

  /// Message from the most recent failed drain, cleared by the next success.
  final String? lastError;

  SyncRunState copyWith({
    bool? draining,
    DateTime? lastSyncAt,
    Object? lastError = _sentinel,
  }) {
    return SyncRunState(
      draining: draining ?? this.draining,
      lastSyncAt: lastSyncAt ?? this.lastSyncAt,
      lastError: identical(lastError, _sentinel)
          ? this.lastError
          : lastError as String?,
    );
  }
}

const Object _sentinel = Object();

/// Drives the three real-time signals — WebSocket frame, connectivity
/// restored, app foregrounded — into two actions:
///
/// 1. `SyncRepository.fetchAndApplyAll` (drain the per-device cursor).
/// 2. `OutboxFlusher.flush` (send queued offline mutations).
///
/// Concurrent invocations dedupe through a `_running` flag so the three
/// signals can fire freely without piling up. Logout / dispose tears down
/// the WS client + connectivity subscription + lifecycle observer.
class SyncOrchestrator with WidgetsBindingObserver {
  SyncOrchestrator({
    required SyncRepository syncRepository,
    required LocalStore localStore,
    required MobileWebSocketClient webSocketClient,
    required Future<FlushReport> Function(AppSession) flushOutbox,
    Stream<List<ConnectivityResult>>? connectivityStream,
    void Function()? onLibraryChanged,
    void Function(Map<String, dynamic>)? onFaceEvent,
  }) : _syncRepository = syncRepository,
       _localStore = localStore,
       _webSocketClient = webSocketClient,
       _flushOutbox = flushOutbox,
       _connectivityStream = connectivityStream,
       _onLibraryChanged = onLibraryChanged,
       _onFaceEvent = onFaceEvent;

  final SyncRepository _syncRepository;
  final LocalStore _localStore;
  final MobileWebSocketClient _webSocketClient;
  final Future<FlushReport> Function(AppSession) _flushOutbox;
  final Stream<List<ConnectivityResult>>? _connectivityStream;
  final void Function()? _onLibraryChanged;
  final void Function(Map<String, dynamic>)? _onFaceEvent;

  AppSession? _session;
  StreamSubscription<List<ConnectivityResult>>? _connectivitySub;
  bool _draining = false;
  bool _disposed = false;
  final ValueNotifier<SyncRunState> _runState = ValueNotifier<SyncRunState>(
    const SyncRunState(),
  );

  /// Live view of drain activity and the last success/failure, for the app-bar
  /// connection indicator.
  ValueListenable<SyncRunState> get runState => _runState;

  /// Bind the orchestrator to a logged-in session. Idempotent: calling with
  /// the same session is a no-op; calling with a different session tears
  /// down the previous wiring first.
  Future<void> attach(AppSession session) async {
    if (_session?.token == session.token) return;
    if (_session != null) await detach();

    _session = session;
    WidgetsBinding.instance.addObserver(this);
    _connectivitySub = _connectivityStream?.listen(_onConnectivityChanged);
    _webSocketClient.connect(
      session,
      onWakeup: _onWebSocketWakeup,
      onMessage: _onFaceEvent,
    );
    // Initial drain — covers the case where the app starts already online
    // and the lifecycle/connectivity events have already fired.
    unawaited(_drain(syncFromServer: true, flushPending: true));
  }

  Future<void> detach() async {
    final session = _session;
    _session = null;
    WidgetsBinding.instance.removeObserver(this);
    await _connectivitySub?.cancel();
    _connectivitySub = null;
    await _webSocketClient.close();
    if (session == null) {
      // Nothing else to clean up.
    }
    _setRunState(_runState.value.copyWith(draining: false));
  }

  /// Permanent teardown for the owning provider: detach, then release the
  /// run-state notifier. [detach] stays reversible — logout detaches, the next
  /// login attaches again.
  Future<void> dispose() async {
    if (_disposed) return;
    await detach();
    _disposed = true;
    _runState.dispose();
  }

  // ===== Signal handlers =====

  void _onWebSocketWakeup() {
    // WS frame: server has news. Don't bother with the outbox — incoming
    // events have nothing to do with our outgoing queue.
    unawaited(_drain(syncFromServer: true, flushPending: false));
  }

  void _onConnectivityChanged(List<ConnectivityResult> results) {
    // `none` events fire on connectivity loss — nothing to drain. On any
    // other transition, treat it as "we might be back online" and try.
    if (results.every((r) => r == ConnectivityResult.none)) return;
    unawaited(_drain(syncFromServer: true, flushPending: true));
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      unawaited(_drain(syncFromServer: true, flushPending: true));
    }
  }

  /// Explicitly request a sync drain (e.g. after a manual upload completes).
  /// Deduplicated by the [_draining] flag — concurrent calls are no-ops, and
  /// [onLibraryChanged] fires through the normal path when events arrive.
  void triggerSync() {
    unawaited(_drain(syncFromServer: true, flushPending: false));
  }

  // ===== Drain implementation =====

  Future<void> _drain({
    required bool syncFromServer,
    required bool flushPending,
  }) async {
    if (_draining) return;
    final session = _session;
    if (session == null) return;
    _draining = true;
    _setRunState(_runState.value.copyWith(draining: true));
    try {
      if (syncFromServer) {
        try {
          final events = await _syncRepository.fetchAndApplyAll(
            session,
            _localStore,
          );
          _recordSuccess();
          if (events.isNotEmpty) {
            _onLibraryChanged?.call();
          }
        } catch (e, st) {
          // Never swallow silently: a wedged drain is exactly what made a past
          // sync deadlock invisible. Log it; the next signal still retries.
          _recordFailure('sync drain failed', e, st);
        }
      }
      if (flushPending) {
        while (true) {
          FlushReport report;
          try {
            report = await _flushOutbox(session);
          } catch (e, st) {
            _recordFailure('outbox flush failed', e, st);
            break;
          }
          if (report.succeeded == 0 && report.dropped == 0) {
            break;
          }
          if (report.succeeded > 0) {
            try {
              final events = await _syncRepository.fetchAndApplyAll(
                session,
                _localStore,
              );
              _recordSuccess();
              if (events.isNotEmpty) {
                _onLibraryChanged?.call();
              }
            } catch (e, st) {
              _recordFailure('sync drain (post flush) failed', e, st);
              break;
            }
          }
        }
      }
    } finally {
      _draining = false;
      _setRunState(_runState.value.copyWith(draining: false));
    }
  }

  void _recordSuccess() {
    _setRunState(
      _runState.value.copyWith(lastSyncAt: DateTime.now(), lastError: null),
    );
  }

  void _recordFailure(String message, Object error, StackTrace stackTrace) {
    // AppLog, not developer.log: only its debugPrint sink reaches
    // `adb logcat -s flutter`, and these lines exist to be read on a device.
    AppLog.e(LogChannel.sync, message, error: error, stackTrace: stackTrace);
    _setRunState(_runState.value.copyWith(lastError: '$message: $error'));
  }

  void _setRunState(SyncRunState next) {
    if (_disposed) return;
    _runState.value = next;
  }
}
