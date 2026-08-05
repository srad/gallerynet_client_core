import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gallerynet_client_core/core/models/media_view_preferences.dart';
import 'package:gallerynet_client_core/core/models/sync_event.dart';
import 'package:gallerynet_client_core/core/network/api_client.dart';
import 'package:gallerynet_client_core/features/library/domain/media_feed_request.dart';

import 'package:gallerynet_client_core/testing.dart';

class _ResponseAdapter implements HttpClientAdapter {
  _ResponseAdapter({required this.statusCode, required this.body});

  final int statusCode;
  final Object body;
  RequestOptions? lastRequest;

  @override
  void close({bool force = false}) {}

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    lastRequest = options;
    return ResponseBody.fromBytes(
      utf8.encode(jsonEncode(body)),
      statusCode,
      headers: {
        HttpHeaders.contentTypeHeader: ['application/json'],
      },
    );
  }
}

void main() {
  test('normalizeBaseUrl trims trailing slash and defaults to https', () {
    expect(
      ApiClient.normalizeBaseUrl(' gallery.example.com/ '),
      'https://gallery.example.com',
    );
    expect(
      ApiClient.normalizeBaseUrl('http://192.168.1.10:3000/'),
      'http://192.168.1.10:3000',
    );
  });

  test('isTransientNetworkError: only null-status and 5xx are retryable', () {
    DioException withStatus(int? code) => DioException(
      requestOptions: RequestOptions(path: '/x'),
      type: code == null
          ? DioExceptionType.connectionError
          : DioExceptionType.badResponse,
      response: code == null
          ? null
          : Response<dynamic>(
              requestOptions: RequestOptions(path: '/x'),
              statusCode: code,
            ),
    );

    // Retryable: connection failures (no status) and 5xx.
    expect(ApiClient.isTransientNetworkError(withStatus(null)), isTrue);
    expect(ApiClient.isTransientNetworkError(withStatus(503)), isTrue);
    // Not retryable: any 4xx. A 409 is no longer special-cased — the removed
    // `sync_required` gate used to make it a "sync then retry" signal; now it
    // dead-letters like any other 4xx.
    expect(ApiClient.isTransientNetworkError(withStatus(409)), isFalse);
    expect(ApiClient.isTransientNetworkError(withStatus(400)), isFalse);
  });

  test('builds original and thumbnail URLs from managed media paths', () {
    final client = ApiClient();
    final media = buildMedia(id: 'abc123');

    expect(
      client.originalUrl(testSession, media),
      'https://gallery.example.com/uploads/ab/cd/abc123.jpg',
    );
    expect(
      client.thumbnailUrl(testSession, media),
      'https://gallery.example.com/thumbnails/ab/cd/abc123.jpg',
    );
  });

  test('builds trash preview URLs from the media id', () {
    final client = ApiClient();
    final media = buildMedia(id: 'trash-123');

    expect(
      client.trashOriginalUrl(testSession, media),
      'https://gallery.example.com/api/v1/trash/media/trash-123/view',
    );
    expect(
      client.trashThumbnailUrl(testSession, media),
      'https://gallery.example.com/api/v1/trash/media/trash-123/thumbnail',
    );
  });

  test(
    'joinDevice posts the code as a mobile device and builds a session',
    () async {
      final adapter = _ResponseAdapter(
        statusCode: 200,
        body: {
          'ok': true,
          'token': 'join-token',
          'device_uuid': 'device-1',
          'trusted_device_id': 'td-1',
          'user_id': 'user-9',
        },
      );
      final client = ApiClient(adapter: adapter);

      final session = await client.joinDevice(
        baseUrl: 'gallery.example.com',
        code: 'ABCDE-12345',
        deviceName: 'Pixel Test',
        deviceUuid: 'device-1',
      );

      expect(adapter.lastRequest?.uri.path, '/api/v1/auth/devices/join');
      expect(adapter.lastRequest?.data, {
        'code': 'ABCDE-12345',
        'device_kind': 'mobile',
        'device_uuid': 'device-1',
        'device_label': 'Pixel Test',
      });
      expect(session.token, 'join-token');
      expect(session.userId, 'user-9');
      expect(session.baseUrl, 'https://gallery.example.com');
    },
  );

  test('joinDevice reports the server reason, not Dio status text', () async {
    // The two 400s from /auth/devices/join mean opposite things — "no longer
    // valid" is an expired or already-used code, "invalid device code" is one the
    // server has never seen. Dio's own message ("status code of 400") carries
    // neither, so the reason has to be lifted out of the response body or the
    // user is told nothing at all.
    final adapter = _ResponseAdapter(
      statusCode: 400,
      body: {'error': 'this device code is no longer valid'},
    );
    final client = ApiClient(adapter: adapter);

    await expectLater(
      client.joinDevice(
        baseUrl: 'https://gallery.example.com',
        code: 'ABCDE-12345',
        deviceName: 'Pixel Test',
        deviceUuid: 'device-1',
      ),
      throwsA(
        isA<Exception>().having(
          (e) => e.toString(),
          'message',
          contains('this device code is no longer valid'),
        ),
      ),
    );
  });

  test('serverErrorMessage returns null when there is no error envelope', () {
    // Falls back to Dio's own reporting rather than inventing a message: a
    // gateway or proxy failure has no `{"error": ...}` body.
    final plain = DioException(
      requestOptions: RequestOptions(path: '/x'),
      response: Response<dynamic>(
        requestOptions: RequestOptions(path: '/x'),
        statusCode: 502,
        data: '<html>bad gateway</html>',
      ),
    );
    expect(ApiClient.serverErrorMessage(plain), isNull);
    expect(ApiClient.serverErrorMessage(Exception('not dio')), isNull);
  });

  test('joinDevice throws when the server returns no token', () async {
    final adapter = _ResponseAdapter(statusCode: 200, body: {'ok': true});
    final client = ApiClient(adapter: adapter);

    expect(
      () => client.joinDevice(
        baseUrl: 'https://gallery.example.com',
        code: 'ABCDE-12345',
        deviceName: 'Pixel Test',
        deviceUuid: 'device-1',
      ),
      throwsA(isA<Exception>()),
    );
  });

  test(
    'getMedia forwards sort and media_type query params for the library feed',
    () async {
      final adapter = _ResponseAdapter(statusCode: 200, body: const []);
      final client = ApiClient(adapter: adapter);

      await client.getMedia(
        testSession,
        const MediaFeedRequest(
          mediaType: MediaTypeFilter.videos,
          sortBy: MediaSortField.size,
          sortAscending: true,
        ),
      );

      expect(adapter.lastRequest?.uri.path, '/api/v1/media');
      expect(adapter.lastRequest?.queryParameters['media_type'], 'video');
      expect(adapter.lastRequest?.queryParameters['sort'], 'asc');
      expect(adapter.lastRequest?.queryParameters['sort_by'], 'size');
    },
  );

  test(
    'getBootstrap parses disk stats from the mobile bootstrap endpoint',
    () async {
      final adapter = _ResponseAdapter(
        statusCode: 200,
        body: {
          'server_version': '1.2.3',
          'sync_cursor': 9,
          'full_resync_required': false,
          'folders': const [],
          'stats': {
            'total_files': 5,
            'total_images': 4,
            'total_videos': 1,
            'favorite_files': 2,
            'trash_files': 0,
            'total_size_bytes': 1024,
            'disk_free_bytes': 2048,
            'disk_total_bytes': 4096,
          },
          'transfer_defaults': {
            'wifi_only_background_uploads': true,
            'wifi_only_offline_downloads': true,
          },
        },
      );
      final client = ApiClient(adapter: adapter);

      final bootstrap = await client.getBootstrap(testSession);

      expect(adapter.lastRequest?.uri.path, '/api/v1/mobile/bootstrap');
      expect(bootstrap.stats.diskFreeBytes, 2048);
      expect(bootstrap.stats.diskTotalBytes, 4096);
    },
  );

  test('unset filters are omitted from the query, not sent empty', () async {
    // The generated client builds its query map unconditionally, so every unused
    // optional parameter arrives as `null` and Dio renders it as a bare `key=`.
    // The server's `Option<bool>`/`Option<i64>`/`Option<Uuid>` cannot parse an
    // empty string, so axum's `Query` extractor rejected the *whole* request
    // with a bare 400 — no error body, nothing logged. That broke the default
    // library feed completely: it is exactly the no-filters case.
    final adapter = _ResponseAdapter(statusCode: 200, body: const []);
    final client = ApiClient(adapter: adapter);

    await client.getMedia(
      testSession,
      const MediaFeedRequest(limit: 120, page: 1),
    );

    final query = adapter.lastRequest!.uri.queryParameters;
    // What the caller actually set survives...
    expect(query['page'], '1');
    expect(query['limit'], '120');
    expect(query['sort'], 'desc');
    expect(query['sort_by'], 'date');
    // ...and everything it left unset is gone rather than empty. Asserting on
    // absence, not on `''`, is the point: `''` is what produced the 400.
    for (final unset in [
      'favorite',
      'person_id',
      'cluster_id',
      'tags',
      'media_type',
    ]) {
      expect(
        query.containsKey(unset),
        isFalse,
        reason: '$unset must be omitted',
      );
    }
  });

  test(
    'getMedia targets the folder media endpoint when folderId is present',
    () async {
      final adapter = _ResponseAdapter(statusCode: 200, body: const []);
      final client = ApiClient(adapter: adapter);

      await client.getMedia(
        testSession,
        const MediaFeedRequest(folderId: 'folder-42'),
      );

      expect(adapter.lastRequest?.uri.path, '/api/v1/folders/folder-42/media');
    },
  );

  test(
    'getTrashMedia targets the trash endpoint and forwards media_type',
    () async {
      final adapter = _ResponseAdapter(statusCode: 200, body: const []);
      final client = ApiClient(adapter: adapter);

      await client.getTrashMedia(
        testSession,
        mediaType: MediaTypeFilter.photos,
      );

      expect(adapter.lastRequest?.uri.path, '/api/v1/trash/media');
      expect(adapter.lastRequest?.queryParameters['media_type'], 'image');
      expect(adapter.lastRequest?.queryParameters['sort'], 'desc');
    },
  );

  test('deleteFolder targets the folder resource endpoint', () async {
    final adapter = _ResponseAdapter(statusCode: 204, body: const {});
    final client = ApiClient(adapter: adapter);

    await client.deleteFolder(testSession, 'folder-42');

    expect(adapter.lastRequest?.method, 'DELETE');
    expect(adapter.lastRequest?.uri.path, '/api/v1/folders/folder-42');
    expect(
      adapter.lastRequest?.headers[ApiClient.deviceUuidHeader],
      testSession.deviceUuid,
    );
    expect(
      adapter.lastRequest?.headers[HttpHeaders.authorizationHeader],
      'Bearer ${testSession.token}',
    );
  });

  test('reorderFolders sends the ordered folder id list', () async {
    final adapter = _ResponseAdapter(statusCode: 204, body: const {});
    final client = ApiClient(adapter: adapter);

    await client.reorderFolders(testSession, const [
      '22222222-2222-2222-2222-222222222222',
      '11111111-1111-1111-1111-111111111111',
    ]);

    expect(adapter.lastRequest?.method, 'PUT');
    expect(adapter.lastRequest?.uri.path, '/api/v1/folders/reorder');
    expect(adapter.lastRequest?.contentType, Headers.jsonContentType);
    expect(adapter.lastRequest?.data, [
      '22222222-2222-2222-2222-222222222222',
      '11111111-1111-1111-1111-111111111111',
    ]);
  });

  test('people and shares endpoints use the protected web API paths', () async {
    final peopleAdapter = _ResponseAdapter(
      statusCode: 200,
      body: [
        [
          {
            'id': 'person-1',
            'name': 'Sam',
            'is_hidden': false,
            'face_count': 2,
            'confirmed_face_count': 1,
          },
          null,
          null,
        ],
      ],
    );
    final peopleClient = ApiClient(adapter: peopleAdapter);

    final people = await peopleClient.getPeople(testSession);

    expect(peopleAdapter.lastRequest?.uri.path, '/api/v1/people');
    expect(people.single.person.name, 'Sam');

    final sharesAdapter = _ResponseAdapter(
      statusCode: 200,
      body: const [
        {
          'id': 'share-1',
          'token': 'tok',
          'share_type': 'selection',
          'item_count': 2,
          'created_at': '2026-04-19T12:00:00Z',
          'allow_download': true,
        },
      ],
    );
    final sharesClient = ApiClient(adapter: sharesAdapter);

    final shares = await sharesClient.getShares(testSession);

    expect(sharesAdapter.lastRequest?.uri.path, '/api/v1/shares');
    expect(shares.single.allowDownload, isTrue);
  });

  test('visual search by media forwards the similarity query', () async {
    final adapter = _ResponseAdapter(statusCode: 200, body: const []);
    final client = ApiClient(adapter: adapter);

    await client.searchSimilarById(testSession, 'media-1', similarity: 62);

    expect(adapter.lastRequest?.uri.path, '/api/v1/media/media-1/similar');
    expect(adapter.lastRequest?.queryParameters['similarity'], 62);
  });

  // ── sync reads, now on the generated client ───────────────────────────────
  //
  // These four calls used to be hand-written Dio. The generated models are
  // stricter than the hand-rolled `fromJson`s they replace, so the guards below
  // pin the parts of the old tolerance that were load-bearing.

  test(
    'getSyncChanges forwards the cursor window and reads pruned_floor',
    () async {
      final adapter = _ResponseAdapter(
        statusCode: 200,
        body: {
          'cursor': 42,
          'server_cursor': 99,
          'pruned_floor': 7,
          'events': const [],
        },
      );
      final client = ApiClient(adapter: adapter);

      final page = await client.getSyncChanges(
        testSession,
        cursor: 12,
        limit: 50,
      );

      // `uri.path`, not `.path`, so the `/api/v1` prefix is actually verified.
      expect(adapter.lastRequest?.uri.path, '/api/v1/mobile/sync/changes');
      expect(adapter.lastRequest?.queryParameters['cursor'], 12);
      expect(adapter.lastRequest?.queryParameters['limit'], 50);
      expect(page.nextCursor, 42);
      expect(page.serverCursor, 99);
      expect(page.prunedFloor, 7);
    },
  );

  test(
    'an event kind this build does not know still reaches SyncEventUnknown',
    () async {
      // The whole point of the sealed hierarchy's fallthrough: a server that
      // learns a new event kind must not break a client that predates it. The
      // generated `SyncEventDto` types `event_type` as a plain string, so it
      // deserializes fine and the unknown-ness is decided downstream.
      final adapter = _ResponseAdapter(
        statusCode: 200,
        body: {
          'cursor': 1,
          'server_cursor': 1,
          'pruned_floor': 0,
          'events': [
            {
              'id': 1,
              'event_type': 'something.invented.after.this.build',
              'created_at': '2026-04-19T12:00:00Z',
              'payload': {'id': 'media-1'},
            },
          ],
        },
      );
      final client = ApiClient(adapter: adapter);

      final entry = (await client.getSyncChanges(testSession)).events.single;

      expect(entry.eventType, 'something.invented.after.this.build');
      // The payload has to survive as a `Map<String, dynamic>` — DeltaReplay
      // forwards it behind exactly that type test, so a wrapper type leaking out
      // of the generated `JsonObject` would silently drop every payload.
      expect(entry.payload, isA<Map<String, dynamic>>());
      expect(
        SyncEvent.fromJson({
          'id': entry.id,
          'event_type': entry.eventType,
          'created_at': entry.createdAt.toUtc().toIso8601String(),
          'payload': entry.payload,
        }),
        isA<SyncEventUnknown>(),
      );
    },
  );

  test(
    'acknowledgeSyncCursor posts the cursor and returns the clamped one',
    () async {
      final adapter = _ResponseAdapter(statusCode: 200, body: {'cursor': 30});
      final client = ApiClient(adapter: adapter);

      final acked = await client.acknowledgeSyncCursor(testSession, 44);

      expect(adapter.lastRequest?.uri.path, '/api/v1/mobile/sync/ack');
      expect(adapter.lastRequest?.data, {'cursor': 44});
      // The server clamps to its own MAX(id); the client must take its answer.
      expect(acked, 30);
    },
  );

  test('sendSyncCommand posts a single-command batch envelope', () async {
    final adapter = _ResponseAdapter(
      statusCode: 200,
      body: {
        'applied': 1,
        'cursor': 51,
        'affected_ids': ['media-1'],
      },
    );
    final client = ApiClient(adapter: adapter);

    final result = await client.sendSyncCommand(
      testSession,
      commandId: 'cmd-1',
      kind: 'media.trash',
      payload: {
        'media_ids': ['media-1'],
      },
    );

    expect(adapter.lastRequest?.uri.path, '/api/v1/mobile/sync/commands');
    expect(adapter.lastRequest?.data, {
      'commands': [
        {
          'command_id': 'cmd-1',
          'kind': 'media.trash',
          'payload': {
            'media_ids': ['media-1'],
          },
        },
      ],
    });
    expect(result.applied, 1);
    expect(result.cursor, 51);
    expect(result.affectedIds, ['media-1']);
  });

  test(
    'a rejected sync command surfaces as a non-transient DioException',
    () async {
      // The outbox dead-letters 4xx and retries only transient failures, so this
      // classification is what keeps a rejected command from looping forever.
      final adapter = _ResponseAdapter(
        statusCode: 409,
        body: {'error': 'nope'},
      );
      final client = ApiClient(adapter: adapter);

      await expectLater(
        client.sendSyncCommand(
          testSession,
          commandId: 'cmd-1',
          kind: 'media.trash',
          payload: const {},
        ),
        throwsA(
          isA<DioException>().having(
            (e) => ApiClient.isTransientNetworkError(e),
            'isTransientNetworkError',
            isFalse,
          ),
        ),
      );
    },
  );
}
