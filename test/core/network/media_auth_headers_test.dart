import 'package:flutter_test/flutter_test.dart';
import 'package:gallerynet_client_core/core/network/api_client.dart';

import 'package:gallerynet_client_core/testing.dart';

void main() {
  test('mediaAuthHeaders carries the bearer token and the device uuid', () {
    final headers = mediaAuthHeaders(testSession);

    expect(headers['Authorization'], 'Bearer ${testSession.token}');
    // The device UUID is what the static /thumbnails and /uploads routes require
    // in addition to the bearer token — omitting it 401s the image request.
    expect(headers[ApiClient.deviceUuidHeader], testSession.deviceUuid);
  });

  test('mediaAuthHeadersFrom builds both headers from raw values', () {
    final headers = mediaAuthHeadersFrom(token: 'tok', deviceUuid: 'uuid-1');

    expect(headers['Authorization'], 'Bearer tok');
    expect(headers[ApiClient.deviceUuidHeader], 'uuid-1');
  });
}
