import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:gallerynet_client_core/core/network/api_client.dart';
import 'package:gallerynet_client_core/core/storage/preferences_service.dart';
import 'package:gallerynet_client_core/features/sync/data/sync_repository.dart';

/// HTTP-level test harness for the sync drain.
///
/// Serves pre-baked JSON keyed by the `cursor` query parameter, so a test injects
/// raw *server wire* bytes and the whole chain runs for real:
/// `SyncChangesPage.fromJson` → `SyncEventEntry.fromJson` → `DeltaReplay` →
/// `LocalStore`, plus the ACK call. Nothing internal is stubbed, which is what
/// makes these tests able to catch a parsing or cursor-arithmetic bug rather than
/// just re-asserting the shape of a mock.
///
/// Extracted from `sync_wire_integration_test.dart` so the adversarial tests
/// exercise the same path the happy-path tests do.
class SyncWireAdapter implements HttpClientAdapter {
  SyncWireAdapter(this.pages);

  /// cursor → response body. A cursor with no entry yields an empty page, which
  /// is how the drain loop terminates.
  final Map<int, Object> pages;

  /// Every cursor the client asked for, in order — lets a test assert how many
  /// round trips a page cost (a re-fetch loop shows up here).
  final List<int> requestedCursors = [];

  /// Cursors the client ACKed, in order.
  final List<int> acknowledgedCursors = [];

  /// Set to fail the next [failFetches] fetches with a connection error, to
  /// simulate a mid-drain network drop.
  int failFetches = 0;

  @override
  void close({bool force = false}) {}

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    if (options.path.endsWith('/sync/ack')) {
      final data = options.data;
      final cursor = data is Map ? (data['cursor'] as num?)?.toInt() ?? 0 : 0;
      acknowledgedCursors.add(cursor);
      return _json({'cursor': cursor});
    }

    if (failFetches > 0) {
      failFetches--;
      throw DioException.connectionError(
        requestOptions: options,
        reason: 'simulated drop',
      );
    }

    final cursor =
        int.tryParse(options.queryParameters['cursor']?.toString() ?? '0') ?? 0;
    requestedCursors.add(cursor);
    final body =
        pages[cursor] ??
        {'cursor': cursor, 'server_cursor': cursor, 'events': const []};
    return _json(body);
  }

  ResponseBody _json(Object body) => ResponseBody.fromBytes(
    utf8.encode(jsonEncode(body)),
    200,
    headers: {
      HttpHeaders.contentTypeHeader: ['application/json'],
    },
  );
}

// ── wire-format builders ─────────────────────────────────────────────────────
// These mirror exactly what the server writes, so a shape change on the server
// shows up as a test failure rather than as a passing test against a fiction.

Map<String, dynamic> wireMedia(String id, {bool favorite = false}) => {
  'id': id,
  'filename': 'ab/cd/$id.jpg',
  'original_filename': 'IMG_$id.jpg',
  'media_type': 'image',
  'uploaded_at': '2026-04-20T09:00:00Z',
  'original_date': '2026-04-20T08:00:00Z',
  'size_bytes': 1024,
  'is_favorite': favorite,
};

Map<String, dynamic> wirePage(
  int cursor,
  int serverCursor,
  List<Map<String, dynamic>> events,
) => {'cursor': cursor, 'server_cursor': serverCursor, 'events': events};

Map<String, dynamic> wireEvent(int id, String type, Object? payload) => {
  'id': id,
  'event_type': type,
  'created_at': '2026-04-20T09:00:00Z',
  'payload': payload,
};

SyncRepository wireRepo(
  SyncWireAdapter adapter,
  PreferencesService prefs, {
  void Function(String eventType)? onApplyFailed,
  void Function()? onHistoryGap,
  Future<void> Function(List<String> mediaIds)? onMediaTrashed,
  Future<void> Function(List<String> mediaIds)? onMediaRestored,
  Future<void> Function(List<String> mediaIds)? onMediaDisposed,
}) {
  return SyncRepository(
    apiClient: ApiClient(adapter: adapter),
    preferencesService: prefs,
    onApplyFailed: onApplyFailed,
    onHistoryGap: onHistoryGap,
    onMediaTrashed: onMediaTrashed,
    onMediaRestored: onMediaRestored,
    onMediaDisposed: onMediaDisposed,
    // Keep backoff sleeps out of the suite's wall clock.
    delay: (_) async {},
  );
}
