import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gallerynet_client_core/core/network/api_client.dart';
import 'package:gallerynet_client_core/features/auth/domain/app_session.dart';

/// Answers every request with one canned status and JSON body, and records
/// the requested paths.
class _CannedAdapter implements HttpClientAdapter {
  _CannedAdapter(this.status, this.body);

  final int status;
  final Object? body;
  final List<String> paths = [];

  @override
  void close({bool force = false}) {}

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    paths.add(options.uri.path);
    return ResponseBody.fromBytes(
      utf8.encode(jsonEncode(body)),
      status,
      headers: {
        HttpHeaders.contentTypeHeader: ['application/json'],
      },
    );
  }
}

void main() {
  const session = AppSession(
    baseUrl: 'https://gallery.example.com',
    token: 'tok',
    userId: 'user-1',
    deviceName: 'Test',
    deviceUuid: '11111111-2222-3333-4444-555555555555',
  );
  final hash = 'ab' * 32;

  Map<String, Object?> mediaJson() => {
    'id': 'media-1',
    'filename': 'aa/bb/media-1.jpg',
    'original_filename': 'photo.jpg',
    'folder_path': '2026/2026-04',
    'media_type': 'image',
    'content_hash': hash,
    'uploaded_at': '2026-12-14T10:00:00Z',
    'original_date': '2026-12-14T10:00:00Z',
    'size_bytes': 5,
  };

  test('a hit maps to a duplicate result with id and trash flag', () async {
    final adapter = _CannedAdapter(200, {
      'media': mediaJson(),
      'trashed': true,
    });
    final api = ApiClient(adapter: adapter);

    final result = await api.findMediaByHash(session, sha256: hash);

    expect(adapter.paths.single, endsWith('/media/by-hash/$hash'));
    expect(result, isNotNull);
    expect(result!.mediaId, 'media-1');
    expect(result.duplicate, isTrue);
    expect(result.trashed, isTrue);
  });

  test('404 means the server does not have the bytes', () async {
    final api = ApiClient(adapter: _CannedAdapter(404, {'error': 'Not found'}));

    expect(await api.findMediaByHash(session, sha256: hash), isNull);
  });

  test('other errors propagate so the caller can fall back', () async {
    final api = ApiClient(adapter: _CannedAdapter(500, {'error': 'boom'}));

    expect(
      api.findMediaByHash(session, sha256: hash),
      throwsA(isA<DioException>()),
    );
  });
}
