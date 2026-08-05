/// The app-bar connection indicator renders exactly what
/// [deriveConnectionStatus] returns, so every rule about which signal wins
/// lives here rather than in a widget.
library;

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gallerynet_client_core/core/network/mobile_ws_client.dart';
import 'package:gallerynet_client_core/features/auth/domain/app_session.dart';
import 'package:gallerynet_client_core/features/sync/application/sync_orchestrator.dart';
import 'package:gallerynet_client_core/features/sync/domain/connection_status.dart';
import 'package:gallerynet_client_core/features/upload_queue/domain/upload_queue_state.dart';

const _session = AppSession(
  baseUrl: 'https://gallery.example',
  token: 'token',
  userId: 'user-1',
  deviceName: 'Pixel',
  deviceUuid: 'uuid-1',
);

UploadQueueItem _item(UploadQueueItemStatus status, {String id = 'i'}) {
  return UploadQueueItem(
    id: '$id-${status.name}',
    source: UploadQueueSource.manual,
    fileName: 'photo.jpg',
    targetLabel: 'Library',
    enqueuedAt: DateTime(2026, 7, 27),
    status: status,
  );
}

ConnectionSnapshot _derive({
  AppSession? session = _session,
  WsLinkState link = WsLinkState.connected,
  SyncRunState run = const SyncRunState(),
  UploadQueueState uploads = const UploadQueueState(),
  List<ConnectivityResult>? connectivity,
  int? serverCursor,
  int? localCursor,
}) {
  return deriveConnectionStatus(
    session: session,
    link: link,
    run: run,
    uploads: uploads,
    connectivity: connectivity,
    serverCursor: serverCursor,
    localCursor: localCursor,
  );
}

void main() {
  group('link state', () {
    test(
      'a live socket reads as connected and carries the session identity',
      () {
        final snapshot = _derive();

        expect(snapshot.state, ServerConnectionState.connected);
        expect(snapshot.activity, ConnectionActivity.idle);
        expect(snapshot.serverUrl, 'https://gallery.example');
        expect(snapshot.deviceName, 'Pixel');
      },
    );

    test('a pending backoff reads as retrying, not as connecting', () {
      // The distinction is the whole point of the indicator: "we tried and the
      // server did not answer" must not look like "we are still dialling".
      expect(
        _derive(link: WsLinkState.waiting).state,
        ServerConnectionState.retrying,
      );
    });

    test('idle and connecting both read as connecting', () {
      // `idle` is the sliver between login and the orchestrator's attach.
      expect(
        _derive(link: WsLinkState.idle).state,
        ServerConnectionState.connecting,
      );
      expect(
        _derive(link: WsLinkState.connecting).state,
        ServerConnectionState.connecting,
      );
    });
  });

  group('precedence', () {
    test('no session outranks everything else', () {
      final snapshot = _derive(session: null, link: WsLinkState.connected);

      expect(snapshot.state, ServerConnectionState.signedOut);
      expect(snapshot.serverUrl, isNull);
      expect(snapshot.canSyncNow, isFalse);
    });

    test('a signed-out snapshot still reports the upload queue', () {
      final snapshot = _derive(
        session: null,
        uploads: UploadQueueState(
          items: [
            _item(UploadQueueItemStatus.queued),
            _item(UploadQueueItemStatus.failed),
          ],
          isPaused: true,
        ),
      );

      expect(snapshot.pendingUploads, 1);
      expect(snapshot.failedUploads, 1);
      expect(snapshot.uploadsPaused, isTrue);
    });

    test('a dead device network outranks a stale "connected" link', () {
      final snapshot = _derive(
        link: WsLinkState.connected,
        connectivity: const [ConnectivityResult.none],
      );

      expect(snapshot.state, ServerConnectionState.offline);
    });

    test('unknown connectivity is not offline', () {
      // Null means "the plugin told us nothing" (e.g. under flutter test) —
      // never evidence that the device is offline.
      expect(
        _derive(connectivity: null).state,
        ServerConnectionState.connected,
      );
      expect(
        _derive(connectivity: const []).state,
        ServerConnectionState.connected,
      );
    });

    test('a mixed connectivity list is online', () {
      expect(
        _derive(
          connectivity: const [
            ConnectivityResult.none,
            ConnectivityResult.wifi,
          ],
        ).state,
        ServerConnectionState.connected,
      );
    });
  });

  group('activity', () {
    test('a running drain reads as syncing and blocks a manual sync', () {
      final snapshot = _derive(run: const SyncRunState(draining: true));

      expect(snapshot.activity, ConnectionActivity.syncing);
      expect(snapshot.isBusy, isTrue);
      expect(snapshot.canSyncNow, isFalse);
    });

    test('a running upload queue reads as uploading', () {
      final snapshot = _derive(
        uploads: const UploadQueueState(isRunning: true),
      );

      expect(snapshot.activity, ConnectionActivity.uploading);
      expect(snapshot.canSyncNow, isTrue);
    });

    test('a paused queue is not activity', () {
      final snapshot = _derive(
        uploads: const UploadQueueState(isRunning: true, isPaused: true),
      );

      expect(snapshot.activity, ConnectionActivity.idle);
    });

    test('offline never spins', () {
      final snapshot = _derive(
        run: const SyncRunState(draining: true),
        connectivity: const [ConnectivityResult.none],
      );

      expect(snapshot.activity, ConnectionActivity.idle);
    });
  });

  group('upload counts', () {
    test('pending counts queued and in-flight items, failures separately', () {
      final snapshot = _derive(
        uploads: UploadQueueState(
          items: [
            _item(UploadQueueItemStatus.queued, id: 'a'),
            _item(UploadQueueItemStatus.uploading, id: 'b'),
            _item(UploadQueueItemStatus.completed, id: 'c'),
            _item(UploadQueueItemStatus.failed, id: 'd'),
          ],
        ),
      );

      expect(snapshot.pendingUploads, 2);
      expect(snapshot.failedUploads, 1);
      expect(snapshot.hasUploads, isTrue);
      expect(snapshot.hasUploadTrouble, isTrue);
    });
  });

  group('behind the server', () {
    test('true only when both cursors are known and the local one trails', () {
      expect(_derive(serverCursor: 9, localCursor: 4).behindServer, isTrue);
      expect(_derive(serverCursor: 9, localCursor: 9).behindServer, isFalse);
      expect(_derive(serverCursor: 4, localCursor: 9).behindServer, isFalse);
    });

    test('a missing cursor reading is not evidence of being behind', () {
      expect(_derive(serverCursor: 9, localCursor: null).behindServer, isFalse);
      expect(_derive(serverCursor: null, localCursor: 4).behindServer, isFalse);
    });
  });

  test('the last drain result passes through', () {
    final at = DateTime(2026, 7, 27, 10, 30);
    final snapshot = _derive(
      run: SyncRunState(lastSyncAt: at, lastError: 'sync drain failed: boom'),
    );

    expect(snapshot.lastSyncAt, at);
    expect(snapshot.lastError, 'sync drain failed: boom');
  });
}
