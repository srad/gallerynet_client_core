class AppSession {
  const AppSession({
    required this.baseUrl,
    required this.token,
    required this.userId,
    required this.deviceName,
    required this.deviceUuid,
  });

  final String baseUrl;
  final String token;
  final String userId;
  final String deviceName;

  /// Stable, client-generated UUID persisted across logouts and sessions.
  /// Sent as the `X-Device-Uuid` header on every authenticated request so the
  /// server can key rate limits and per-device cursors by identity rather than
  /// a rotating bearer token.
  final String deviceUuid;
}
