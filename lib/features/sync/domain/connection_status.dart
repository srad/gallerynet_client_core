import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/foundation.dart';

import 'package:gallerynet_client_core/core/network/mobile_ws_client.dart';
import 'package:gallerynet_client_core/features/auth/domain/app_session.dart';
import '../../upload_queue/domain/upload_queue_state.dart';
import 'package:gallerynet_client_core/features/sync/application/sync_orchestrator.dart';

/// How the device stands relative to its GalleryNet server.
///
/// Ordered by the precedence [deriveConnectionStatus] applies: a missing
/// session outranks a missing network, which outranks anything the realtime
/// link reports.
enum ServerConnectionState {
  /// No device session. The router redirects to `/login` in this case, so the
  /// indicator only ever shows it for the frame during logout.
  signedOut,

  /// The device itself has no network — nothing to say about the server.
  offline,

  /// The realtime link dropped and a backoff retry is pending.
  retrying,

  /// A connection attempt is in flight.
  connecting,

  /// The realtime link is up.
  connected,
}

/// Transient work layered over the stable [ServerConnectionState].
enum ConnectionActivity { idle, syncing, uploading }

/// A sync counts as "just now" inside this window, which the popup renders as
/// a relative time instead of a timestamp.
const Duration connectionRecentSyncWindow = Duration(hours: 1);

/// Everything the app-bar indicator and its popover render, in one immutable
/// value. Pure data: no Flutter widgets, so the derivation below is testable
/// without pumping a widget tree.
@immutable
class ConnectionSnapshot {
  const ConnectionSnapshot({
    this.state = ServerConnectionState.signedOut,
    this.activity = ConnectionActivity.idle,
    this.serverUrl,
    this.deviceName,
    this.pendingUploads = 0,
    this.failedUploads = 0,
    this.uploadsPaused = false,
    this.behindServer = false,
    this.lastSyncAt,
    this.lastError,
  });

  final ServerConnectionState state;
  final ConnectionActivity activity;
  final String? serverUrl;
  final String? deviceName;

  /// Queued or in-flight uploads.
  final int pendingUploads;

  /// Uploads that ended in an error and are still in the queue.
  final int failedUploads;

  final bool uploadsPaused;

  /// The local cursor trails the cursor the last bootstrap reported.
  ///
  /// A *hint only* — the bootstrap cursor is a snapshot that goes stale as the
  /// server advances — so it feeds the popup's detail lines and never the
  /// indicator's color.
  final bool behindServer;

  final DateTime? lastSyncAt;
  final String? lastError;

  bool get isSignedOut => state == ServerConnectionState.signedOut;
  bool get isConnected => state == ServerConnectionState.connected;
  bool get isBusy => activity != ConnectionActivity.idle;
  bool get hasUploads => pendingUploads > 0 || failedUploads > 0;
  bool get hasUploadTrouble => failedUploads > 0;

  /// Manual sync is pointless without a session, and while one is already
  /// running it would just be dropped by the orchestrator's dedupe flag.
  bool get canSyncNow => !isSignedOut && activity != ConnectionActivity.syncing;
}

/// The single derivation of a [ConnectionSnapshot] from the raw signals.
///
/// [connectivity] is null when device connectivity is unknown (no plugin, e.g.
/// under `flutter test`); unknown is treated as online so the realtime link
/// stays the deciding signal.
///
/// [serverCursor] / [localCursor] are null while their providers are loading or
/// have failed, in which case [ConnectionSnapshot.behindServer] stays false —
/// a missing reading is not evidence of being behind.
ConnectionSnapshot deriveConnectionStatus({
  required AppSession? session,
  required WsLinkState link,
  required SyncRunState run,
  required UploadQueueState uploads,
  required List<ConnectivityResult>? connectivity,
  int? serverCursor,
  int? localCursor,
}) {
  final pending = uploads.items
      .where(
        (item) =>
            item.status == UploadQueueItemStatus.queued ||
            item.status == UploadQueueItemStatus.uploading,
      )
      .length;
  final failed = uploads.failedCount;

  if (session == null) {
    return ConnectionSnapshot(
      pendingUploads: pending,
      failedUploads: failed,
      uploadsPaused: uploads.isPaused,
    );
  }

  final offline =
      connectivity != null &&
      connectivity.isNotEmpty &&
      connectivity.every((result) => result == ConnectivityResult.none);

  final state = switch (link) {
    _ when offline => ServerConnectionState.offline,
    WsLinkState.connected => ServerConnectionState.connected,
    WsLinkState.connecting => ServerConnectionState.connecting,
    WsLinkState.waiting => ServerConnectionState.retrying,
    // No attempt in flight: the orchestrator attaches right after login, so
    // this is the brief window before the first connect.
    WsLinkState.idle => ServerConnectionState.connecting,
  };

  final activity = switch (state) {
    ServerConnectionState.offline ||
    ServerConnectionState.signedOut => ConnectionActivity.idle,
    _ when run.draining => ConnectionActivity.syncing,
    _ when uploads.isRunning && !uploads.isPaused =>
      ConnectionActivity.uploading,
    _ => ConnectionActivity.idle,
  };

  return ConnectionSnapshot(
    state: state,
    activity: activity,
    serverUrl: session.baseUrl,
    deviceName: session.deviceName,
    pendingUploads: pending,
    failedUploads: failed,
    uploadsPaused: uploads.isPaused,
    behindServer:
        serverCursor != null &&
        localCursor != null &&
        localCursor < serverCursor,
    lastSyncAt: run.lastSyncAt,
    lastError: run.lastError,
  );
}
