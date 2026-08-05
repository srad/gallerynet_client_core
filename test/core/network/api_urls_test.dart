import 'package:flutter_test/flutter_test.dart';
import 'package:gallerynet_client_core/core/network/api_urls.dart';

void main() {
  group('apiHttpUrl', () {
    test('prepends /api/v1 to the path', () {
      expect(
        apiHttpUrl(baseUrl: 'https://my.host:3000', path: '/people/stats'),
        'https://my.host:3000/api/v1/people/stats',
      );
    });

    test('strips trailing slashes from base url', () {
      expect(
        apiHttpUrl(baseUrl: 'https://my.host:3000/', path: '/people'),
        'https://my.host:3000/api/v1/people',
      );
      expect(
        apiHttpUrl(baseUrl: 'https://my.host:3000///', path: '/people'),
        'https://my.host:3000/api/v1/people',
      );
    });

    test('adds default https scheme to bare host', () {
      expect(
        apiHttpUrl(baseUrl: 'my.host:3000', path: '/x'),
        'https://my.host:3000/api/v1/x',
      );
    });

    test('inserts a leading slash on path if missing', () {
      expect(
        apiHttpUrl(baseUrl: 'https://h:3000', path: 'people/stats'),
        'https://h:3000/api/v1/people/stats',
      );
    });

    test('preserves http scheme', () {
      expect(
        apiHttpUrl(baseUrl: 'http://h:3000', path: '/x'),
        'http://h:3000/api/v1/x',
      );
    });
  });

  group('apiWsUri', () {
    test('uses ws:// for http base', () {
      expect(
        apiWsUri(baseUrl: 'http://my.host:3000', path: '/ws').toString(),
        'ws://my.host:3000/api/v1/ws',
      );
    });

    test('uses wss:// for https base', () {
      expect(
        apiWsUri(baseUrl: 'https://my.host:3000', path: '/ws').toString(),
        'wss://my.host:3000/api/v1/ws',
      );
    });

    test('always nests under /api/v1', () {
      // Regression: connecting to /ws (no /api prefix) returns 404 and the
      // mobile client retries forever in silence. The whole HTTP router is
      // nested under /api in main.rs, so the WS upgrade endpoint has the
      // same prefix.
      final uri = apiWsUri(baseUrl: 'https://h:3000', path: '/ws');
      expect(uri.path, '/api/v1/ws');
    });

    test('strips trailing slashes from base url', () {
      expect(
        apiWsUri(baseUrl: 'https://h:3000/', path: '/ws').toString(),
        'wss://h:3000/api/v1/ws',
      );
    });

    test('inserts a leading slash on path if missing', () {
      expect(
        apiWsUri(baseUrl: 'http://h:3000', path: 'ws').toString(),
        'ws://h:3000/api/v1/ws',
      );
    });

    test('handles bare-host base by defaulting to https/wss', () {
      expect(
        apiWsUri(baseUrl: 'my.host:3000', path: '/ws').toString(),
        'wss://my.host:3000/api/v1/ws',
      );
    });
  });

  group('staticUrl', () {
    test('does NOT add /api prefix (static mounts live at root)', () {
      // /uploads, /thumbnails and /trash/* are mounted with `merge`, not
      // `nest("/api", ...)`. Adding /api here would break image loading.
      expect(
        staticUrl(baseUrl: 'https://h:3000', path: '/thumbnails/ab/cd/x.jpg'),
        'https://h:3000/thumbnails/ab/cd/x.jpg',
      );
      expect(
        staticUrl(baseUrl: 'https://h:3000', path: '/uploads/x.jpg'),
        'https://h:3000/uploads/x.jpg',
      );
    });

    test('strips trailing slashes from base url', () {
      expect(
        staticUrl(baseUrl: 'https://h:3000/', path: '/uploads/x.jpg'),
        'https://h:3000/uploads/x.jpg',
      );
    });

    test('inserts a leading slash on path if missing', () {
      expect(
        staticUrl(baseUrl: 'https://h:3000', path: 'uploads/x.jpg'),
        'https://h:3000/uploads/x.jpg',
      );
    });
  });
}
