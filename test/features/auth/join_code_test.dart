import 'package:flutter_test/flutter_test.dart';
import 'package:gallerynet_client_core/features/auth/domain/join_code.dart';

void main() {
  test('parses a /join#<code> QR into base URL and code', () {
    final parsed = JoinCode.tryParse(
      'https://gallery.example.com/join#ABCDE-12345',
    );
    expect(parsed, isNotNull);
    expect(parsed!.baseUrl, 'https://gallery.example.com');
    expect(parsed.code, 'ABCDE-12345');
  });

  test('keeps an explicit port for local-network servers', () {
    final parsed = JoinCode.tryParse('http://192.168.1.10:3000/join#WXYZ-0001');
    expect(parsed!.baseUrl, 'http://192.168.1.10:3000');
    expect(parsed.code, 'WXYZ-0001');
  });

  test('decodes a percent-encoded fragment', () {
    final parsed = JoinCode.tryParse('https://host/join#AB%2DCD');
    expect(parsed!.code, 'AB-CD');
  });

  test('rejects values that are not a usable join link', () {
    expect(JoinCode.tryParse(null), isNull);
    expect(JoinCode.tryParse(''), isNull);
    expect(
      JoinCode.tryParse('https://gallery.example.com/join'),
      isNull,
    ); // no code
    expect(JoinCode.tryParse('just-some-text'), isNull); // not a URL
  });
}
