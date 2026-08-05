import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:math';

import 'package:flutter/foundation.dart';
import 'package:web_socket_channel/io.dart';
import 'package:web_socket_channel/web_socket_channel.dart';

import '../../features/auth/domain/app_session.dart';
import 'api_client.dart';
import 'api_urls.dart';

/// Pluggable connector — production uses [_realConnect] which opens an
/// IO-backed WebSocket (mobile / desktop). Tests substitute their own
/// connector that returns a `WebSocketChannel` driven by a `StreamController`.
typedef WebSocketConnector =
    Future<WebSocketChannel> Function(Uri uri, Map<String, dynamic> headers);

Future<WebSocketChannel> _realConnect(
  Uri uri,
  Map<String, dynamic> headers,
) async {
  // `WebSocket.connect` (dart:io) lets us inject the bearer + device-UUID
  // headers needed by the server's auth middleware. The `web_socket_channel`
  // package's IOWebSocketChannel wraps that into the channel API.
  final socket = await WebSocket.connect(uri.toString(), headers: headers);
  return IOWebSocketChannel(socket);
}

/// Observable state of the realtime link, in the order a healthy connection
/// walks through it: [connecting] → [connected], back to [waiting] while the
/// backoff timer runs after a drop, [idle] once nothing is being attempted.
///
/// This is the app's only *observed* (rather than inferred) signal that the
/// device can reach its server, so the app-bar connection indicator reads it
/// directly instead of guessing from provider loading flags.
enum WsLinkState { idle, connecting, connected, waiting }

/// Connects to the server's `/ws` endpoint using the mobile bearer + UUID
/// auth headers, and fires [onWakeup] every time a frame arrives.
///
/// The frame body is intentionally ignored — receipt is the wakeup signal.
/// Anything else (web-shaped `WsMessage` JSON, server-side ping replies)
/// is fine; the orchestrator triggers `fetchAndApplyAll` on every receipt.
///
/// Reconnects on disconnect with jittered exponential backoff
/// (200ms → 30s, ±30% jitter). Resets the backoff once a connection has
/// been stable for 10s — a flaky network that drops every minute won't
/// accumulate backoff.
class MobileWebSocketClient {
  MobileWebSocketClient({
    ApiClient? apiClient,
    WebSocketConnector? connector,
    Random? random,
    Future<void> Function(Duration)? delay,
  }) : _connector = connector ?? _realConnect,
       _random = random ?? Random(),
       _delay = delay ?? Future<void>.delayed {
    // apiClient is reserved for future protocol-aware features (e.g. sending
    // pings derived from `ApiClient` defaults). Keep the param for binary
    // compatibility with the Riverpod wiring even though it's unused today.
    final _ = apiClient;
  }

  final WebSocketConnector _connector;
  final Random _random;
  final Future<void> Function(Duration) _delay;

  final ValueNotifier<WsLinkState> _linkState = ValueNotifier<WsLinkState>(
    WsLinkState.idle,
  );

  StreamSubscription<dynamic>? _sub;
  WebSocketChannel? _channel;
  Timer? _stabilityTimer;
  bool _disposed = false;
  bool _closed = false;
  int _generation = 0;
  int _backoffAttempt = 0;
  void Function(Map<String, dynamic>)? _onMessage;

  /// Live state of the realtime link. Never notifies after [dispose].
  ValueListenable<WsLinkState> get linkState => _linkState;

  /// Open a connection. Returns immediately — the connection happens in the
  /// background. Subsequent calls without a [close] in between are no-ops.
  ///
  /// [onMessage] is called with the parsed JSON body of each frame that is a
  /// JSON object. Useful for reacting to specific server events (e.g. face
  /// clustering progress) without requiring a full data re-fetch.
  void connect(
    AppSession session, {
    required void Function() onWakeup,
    void Function(Map<String, dynamic>)? onMessage,
  }) {
    if (_disposed) return;
    if (_channel != null) return;
    _closed = false;
    _onMessage = onMessage;
    // Bump the generation so any loop still parked in a backoff `_delay` from a
    // previous connect/close cycle sees itself as stale and exits instead of
    // racing this one.
    _runConnectLoop(session, onWakeup, ++_generation);
  }

  /// Stop the current connection attempt/loop. Reversible: a later [connect]
  /// starts a fresh loop.
  ///
  /// Logout goes through here (via `SyncOrchestrator.detach`), and logging back
  /// in without restarting the app must get realtime back — which is why this
  /// is separate from [dispose].
  Future<void> close() async {
    _closed = true;
    await _teardown();
    _setLinkState(WsLinkState.idle);
  }

  /// Permanent shutdown, for the owning provider's disposal. After this the
  /// client cannot be reconnected and [linkState] stops notifying.
  Future<void> dispose() async {
    if (_disposed) return;
    _disposed = true;
    await close();
    _linkState.dispose();
  }

  Future<void> _teardown() async {
    _stabilityTimer?.cancel();
    _stabilityTimer = null;
    await _sub?.cancel();
    _sub = null;
    final channel = _channel;
    _channel = null;
    // Fire-and-forget: `WebSocketSink.close()` only completes once the peer
    // drains the sink, so awaiting it lets a half-dead socket hang `close()` —
    // and `SyncOrchestrator.attach` awaits `detach`, which would wedge the
    // re-attach after a re-login. The subscription is already cancelled, so
    // nothing is left to read from this channel either way.
    unawaited(channel?.sink.close().catchError((Object _) => null));
  }

  /// A loop/connection is stale once the client was closed or disposed, or once
  /// a newer [connect] took over.
  bool _isStale(int generation) =>
      _disposed || _closed || generation != _generation;

  void _setLinkState(WsLinkState state) {
    if (_disposed) return;
    _linkState.value = state;
  }

  Future<void> _runConnectLoop(
    AppSession session,
    void Function() onWakeup,
    int generation,
  ) async {
    while (!_isStale(generation)) {
      try {
        await _connectOnce(session, onWakeup, generation);
        // _connectOnce returns when the stream closes.
        if (_isStale(generation)) return;
        _setLinkState(WsLinkState.waiting);
        await _delay(_jitteredBackoff(++_backoffAttempt));
      } catch (_) {
        if (_isStale(generation)) return;
        _setLinkState(WsLinkState.waiting);
        await _delay(_jitteredBackoff(++_backoffAttempt));
      }
    }
  }

  Future<void> _connectOnce(
    AppSession session,
    void Function() onWakeup,
    int generation,
  ) async {
    // The whole HTTP API is nested under `/api`, including the WS upgrade
    // endpoint. The shared builder enforces the prefix in one place so a
    // future call site can't drift back to `/ws` and silently 404 again.
    final wsUri = apiWsUri(baseUrl: session.baseUrl, path: '/ws');
    final headers = <String, dynamic>{
      'Authorization': 'Bearer ${session.token}',
      ApiClient.deviceUuidHeader: session.deviceUuid,
    };

    _setLinkState(WsLinkState.connecting);
    final channel = await _connector(wsUri, headers);
    if (_isStale(generation)) {
      // Closed (or superseded) while the handshake was in flight — drop the
      // socket instead of publishing it as the live channel.
      await channel.sink.close();
      return;
    }
    _channel = channel;
    _setLinkState(WsLinkState.connected);

    // Reset the backoff *only* if we stay connected long enough that the
    // disconnect can't be a stuck connect handshake. Without this guard,
    // a server that accepts then immediately drops would loop tightly.
    _stabilityTimer?.cancel();
    _stabilityTimer = Timer(const Duration(seconds: 10), () {
      _backoffAttempt = 0;
    });

    final completer = Completer<void>();
    _sub = channel.stream.listen(
      (data) {
        if (_isStale(generation)) return;
        onWakeup();
        final handler = _onMessage;
        if (handler != null && data is String) {
          try {
            final parsed = jsonDecode(data);
            if (parsed is Map<String, dynamic>) handler(parsed);
          } catch (_) {}
        }
      },
      onError: (_) {
        if (!completer.isCompleted) completer.complete();
      },
      onDone: () {
        if (!completer.isCompleted) completer.complete();
      },
      cancelOnError: true,
    );

    try {
      await completer.future;
    } finally {
      // Only this generation's teardown may clear the shared fields; a newer
      // connect may already own them by the time we get here.
      if (generation == _generation) {
        await _teardown();
      }
    }
  }

  Duration _jitteredBackoff(int attempt) {
    final baseMs = 200 * (1 << (attempt.clamp(1, 8) - 1));
    final cappedMs = baseMs > 30000 ? 30000 : baseMs;
    final jitter = (cappedMs * 0.3 * (_random.nextDouble() * 2 - 1)).round();
    final totalMs = cappedMs + jitter;
    return Duration(milliseconds: totalMs > 0 ? totalMs : 1);
  }
}
