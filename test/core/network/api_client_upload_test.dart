import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gallerynet_client_core/core/network/api_client.dart';
import 'package:gallerynet_client_core/features/auth/domain/app_session.dart';

class _CapturingAdapter implements HttpClientAdapter {
  final List<List<int>> bodies = [];
  final Object response;

  _CapturingAdapter(this.response);

  @override
  void close({bool force = false}) {}

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    final chunks = <int>[];
    if (requestStream != null) {
      await for (final chunk in requestStream) {
        chunks.addAll(chunk);
      }
    }
    bodies.add(chunks);
    final bytes = utf8.encode(jsonEncode(response));
    return ResponseBody.fromBytes(
      bytes,
      200,
      headers: {
        HttpHeaders.contentTypeHeader: ['application/json'],
      },
    );
  }
}

void main() {
  late Directory tempDir;
  late File sampleFile;

  setUp(() async {
    tempDir = await Directory.systemTemp.createTemp('gallerynet-api-upload');
    sampleFile = File('${tempDir.path}/sample.jpg')..writeAsStringSync('xyz');
  });

  tearDown(() async {
    if (await tempDir.exists()) {
      await tempDir.delete(recursive: true);
    }
  });

  const session = AppSession(
    baseUrl: 'https://gallery.example.com',
    token: 'tok',
    userId: 'user-1',
    deviceName: 'Test',
    deviceUuid: '11111111-2222-3333-4444-555555555555',
  );

  test('uploadFiles includes client_asset_id when supplied', () async {
    final adapter = _CapturingAdapter([
      {
        'media': {'id': 'm1'},
      },
    ]);
    final api = ApiClient(adapter: adapter);

    final results = await api.uploadFiles(
      session,
      [sampleFile.path],
      folderId: 'folder-1',
      clientAssetIds: ['device-asset-42'],
    );

    expect(results.single.mediaId, 'm1');
    expect(results.single.duplicate, isFalse);

    final body = utf8.decode(adapter.bodies.single, allowMalformed: true);
    expect(body, contains('name="client_asset_id"'));
    expect(body, contains('device-asset-42'));
    expect(body, contains('name="target_folder_id"'));
    expect(body, contains('folder-1'));
  });

  test('uploadFiles omits client_asset_id when not supplied', () async {
    final adapter = _CapturingAdapter([
      {
        'media': {'id': 'm2'},
      },
    ]);
    final api = ApiClient(adapter: adapter);

    await api.uploadFiles(session, [sampleFile.path]);

    final body = utf8.decode(adapter.bodies.single, allowMalformed: true);
    expect(body, isNot(contains('name="client_asset_id"')));
  });

  test('uploadFiles parses duplicate: true from the response body', () async {
    final adapter = _CapturingAdapter([
      {
        'media': {'id': 'existing'},
        'client_asset_id': 'device-asset-42',
        'duplicate': true,
      },
    ]);
    final api = ApiClient(adapter: adapter);

    final results = await api.uploadFiles(
      session,
      [sampleFile.path],
      clientAssetIds: ['device-asset-42'],
    );

    expect(results.single.duplicate, isTrue);
    expect(results.single.mediaId, 'existing');
    // The server omits `trashed` when false.
    expect(results.single.trashed, isFalse);
  });

  test('uploadFiles parses trashed: true from the response body', () async {
    final adapter = _CapturingAdapter([
      {
        'media': {'id': 'in-trash'},
        'duplicate': true,
        'trashed': true,
      },
    ]);
    final api = ApiClient(adapter: adapter);

    final results = await api.uploadFiles(session, [sampleFile.path]);

    expect(results.single.duplicate, isTrue);
    expect(results.single.trashed, isTrue);
    expect(results.single.mediaId, 'in-trash');
  });

  test(
    'uploadFiles reads only the per-file array the server answers',
    () async {
      // A bare media object is not a valid upload response.
      final adapter = _CapturingAdapter({'id': 'bare'});
      final api = ApiClient(adapter: adapter);

      final results = await api.uploadFiles(session, [sampleFile.path]);

      expect(results.single.mediaId, isNull);
      expect(results.single.duplicate, isFalse);
    },
  );
}
