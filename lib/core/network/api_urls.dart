/// Pure URL builders for the GalleryNet API.
///
/// All HTTP routes the server defines via `app_router(...)` are nested
/// under `/api` (`main.rs:328`). Static-file mounts (`/uploads`,
/// `/thumbnails`, `/trash/...`) live at the root. The WebSocket upgrade
/// endpoint is `/api/ws`.
///
/// Inline URL construction at call sites has bitten us once already
/// (the WS client connecting to `/ws` and silently 404'ing). These
/// helpers are pure functions and have unit-test coverage so a future
/// regression is caught here, not on the device.
library;

import 'api_client.dart';

/// Version prefix every HTTP/WS API route sits under on the server
/// (`presentation::API_PREFIX`). Defined once here so the Dio base URL and
/// these pure URL builders share a single source of truth.
const apiPrefix = '/api/v1';

/// Strip trailing slashes and prepend a default scheme so callers can
/// pass a bare host (`example.com`) or a fully-qualified URL.
String _normalize(String baseUrl) => ApiClient.normalizeBaseUrl(baseUrl);

String _ensureLeadingSlash(String path) =>
    path.startsWith('/') ? path : '/$path';

/// `<base><apiPrefix><path>` — the URL pattern every Dio call uses.
///
/// Example:
///   `apiHttpUrl(baseUrl: 'https://my.host:3000', path: '/people/stats')`
///   → `https://my.host:3000/api/v1/people/stats`
///
/// Both parameters are named because both are bare [String]s: passed the wrong
/// way round they would still compile and silently build a nonsense URL.
String apiHttpUrl({required String baseUrl, required String path}) =>
    '${_normalize(baseUrl)}$apiPrefix${_ensureLeadingSlash(path)}';

/// `<wsScheme>://<host>:<port><apiPrefix><path>` for the WebSocket upgrade.
///
/// Mirrors [apiHttpUrl] but rewrites the URL scheme to `ws`/`wss` so
/// `WebSocket.connect` accepts it.
Uri apiWsUri({required String baseUrl, required String path}) {
  final normalized = _normalize(baseUrl);
  final wsBase = normalized.replaceFirst(RegExp(r'^http'), 'ws');
  return Uri.parse('$wsBase$apiPrefix${_ensureLeadingSlash(path)}');
}

/// `<base><path>` — for the root-level static-file mounts (uploads,
/// thumbnails, trash previews) which intentionally sit outside `/api`.
String staticUrl({required String baseUrl, required String path}) =>
    '${_normalize(baseUrl)}${_ensureLeadingSlash(path)}';
