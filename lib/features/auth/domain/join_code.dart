/// A scanned add-a-device payload: the server base URL plus the single-use code.
///
/// The web app renders the QR as `${origin}/join#<code>`, so one scan carries both
/// the server to talk to and the code to redeem.
class JoinCode {
  const JoinCode({required this.baseUrl, required this.code});

  final String baseUrl;
  final String code;

  /// Parse a scanned QR value. Returns `null` if it is not a usable
  /// `<scheme>://<host>[:port]/join#<code>` link (so the scanner can keep
  /// looking rather than acting on an unrelated barcode).
  static JoinCode? tryParse(String? raw) {
    if (raw == null || raw.trim().isEmpty) return null;
    final uri = Uri.tryParse(raw.trim());
    if (uri == null || !uri.hasScheme || uri.host.isEmpty) return null;
    final code = Uri.decodeComponent(uri.fragment).trim();
    if (code.isEmpty) return null;
    final port = uri.hasPort ? ':${uri.port}' : '';
    return JoinCode(baseUrl: '${uri.scheme}://${uri.host}$port', code: code);
  }
}
