/// Covers the observable link state the app-bar connection indicator reads,
/// and the close/dispose split that makes reconnecting after a logout possible.
library;

import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:gallerynet_client_core/core/network/mobile_ws_client.dart';
import 'package:stream_channel/stream_channel.dart';
import 'package:web_socket_channel/web_socket_channel.dart';

import 'package:gallerynet_client_core/testing.dart';

class _FakeChannel extends StreamChannelMixin<dynamic>
    implements WebSocketChannel {
  _FakeChannel(this._inner);
  final StreamChannel<dynamic> _inner;

  @override
  Stream<dynamic> get stream => _inner.stream;

  @override
  WebSocketSink get sink => _NoopSink(_inner.sink);

  @override
  Future<void> get ready => Future.value();

  @override
  int? get closeCode => null;

  @override
  String? get closeReason => null;

  @override
  String? get protocol => null;
}

class _NoopSink implements WebSocketSink {
  _NoopSink(this._inner);
  final StreamSink<dynamic> _inner;

  @override
  void add(dynamic data) => _inner.add(data);
  @override
  Future<dynamic> close([int? closeCode, String? closeReason]) =>
      _inner.close();
  @override
  void addError(Object error, [StackTrace? stackTrace]) =>
      _inner.addError(error, stackTrace);
  @override
  Future<dynamic> addStream(Stream<dynamic> stream) => _inner.addStream(stream);
  @override
  Future<dynamic> get done => _inner.done;
}

Future<void> _settle([int turns = 4]) async {
  for (var i = 0; i < turns; i++) {
    await Future<void>.delayed(Duration.zero);
  }
}

void main() {
  test(
    'link state walks connecting → connected → waiting → connected',
    () async {
      final channels = <StreamChannelController<dynamic>>[];
      final observed = <WsLinkState>[];
      final gate = <Completer<void>>[Completer<void>()];

      final client = MobileWebSocketClient(
        connector: (_, _) async {
          final controller = StreamChannelController<dynamic>();
          channels.add(controller);
          return _FakeChannel(controller.foreign);
        },
        // Hold the loop in its backoff until the test releases it, so `waiting`
        // is observable rather than a microtask-long blip.
        delay: (_) => gate.last.future,
      );
      client.linkState.addListener(() => observed.add(client.linkState.value));

      client.connect(testSession, onWakeup: () {});
      await _settle();
      expect(observed, [WsLinkState.connecting, WsLinkState.connected]);

      // Server drops the socket: the loop reports waiting while it backs off.
      await channels.first.local.sink.close();
      await _settle();
      expect(observed.last, WsLinkState.waiting);

      // Release the backoff — the next attempt reconnects.
      gate
        ..add(Completer<void>())
        ..first.complete();
      await _settle();
      expect(observed.last, WsLinkState.connected);
      expect(channels, hasLength(2));

      await client.dispose();
    },
  );

  test('close is reversible: connect after close reconnects', () async {
    // Regression: `close()` used to latch `_disposed`, so logging out (which
    // detaches the orchestrator) killed realtime for the rest of the process —
    // logging back in without restarting the app never reconnected.
    var connects = 0;
    final client = MobileWebSocketClient(
      connector: (_, _) async {
        connects++;
        return _FakeChannel(StreamChannelController<dynamic>().foreign);
      },
      delay: (_) async {},
    );

    client.connect(testSession, onWakeup: () {});
    await _settle();
    expect(connects, 1);
    expect(client.linkState.value, WsLinkState.connected);

    await client.close();
    expect(client.linkState.value, WsLinkState.idle);

    client.connect(testSession, onWakeup: () {});
    await _settle();
    expect(connects, 2, reason: 'a closed client must accept a fresh connect');
    expect(client.linkState.value, WsLinkState.connected);

    await client.dispose();
  });

  test('dispose is permanent: connect after dispose does nothing', () async {
    var connects = 0;
    final client = MobileWebSocketClient(
      connector: (_, _) async {
        connects++;
        return _FakeChannel(StreamChannelController<dynamic>().foreign);
      },
      delay: (_) async {},
    );

    client.connect(testSession, onWakeup: () {});
    await _settle();
    expect(connects, 1);

    await client.dispose();
    client.connect(testSession, onWakeup: () {});
    await _settle();
    expect(connects, 1);
  });
}
