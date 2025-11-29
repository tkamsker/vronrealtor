import 'dart:convert';
import 'package:flutter_test/flutter_test.dart';
import 'package:vrone_realtor/features/auth/data/auth_model.dart';

void main() {
  group('AuthToken', () {
    test('toJson converts AuthToken to correct JSON map', () {
      final token = AuthToken(
        accessToken: 'test_access_token',
        activeRoles: {'merchants': 'MERCHANT'},
      );
      final json = token.toJson();

      expect(json, {
        'MERCHANT': {'accessToken': 'test_access_token'},
        'activeRoles': {'merchants': 'MERCHANT'},
      });
    });

    test('toBase64 encodes AuthToken to a valid Base64 string', () {
      final token = AuthToken(
        accessToken: 'test_access_token',
        activeRoles: {'merchants': 'MERCHANT'},
      );
      final base64String = AuthToken.toBase64(token);

      final expectedJsonString = jsonEncode({
        'MERCHANT': {'accessToken': 'test_access_token'},
        'activeRoles': {'merchants': 'MERCHANT'},
      });
      final expectedBase64 = base64Encode(utf8.encode(expectedJsonString));

      expect(base64String, expectedBase64);
    });

    test('fromBase64 decodes a valid Base64 string to AuthToken', () {
      final originalToken = AuthToken(
        accessToken: 'test_access_token_decode',
        activeRoles: {'merchants': 'MERCHANT_DECODE'},
      );
      final base64String = AuthToken.toBase64(originalToken);
      final decodedToken = AuthToken.fromBase64(base64String);

      expect(decodedToken.accessToken, originalToken.accessToken);
      expect(decodedToken.activeRoles, originalToken.activeRoles);
    });

    test('fromBase64 throws an error for invalid Base64 string', () {
      const invalidBase64 = 'invalid!';
      expect(() => AuthToken.fromBase64(invalidBase64), throwsFormatException);
    });

    test('fromBase64 throws an error for malformed JSON in Base64 string', () {
      final malformedJsonBase64 = base64Encode(
        utf8.encode('{"MERCHANT": "invalid"}'),
      );
      expect(
        () => AuthToken.fromBase64(malformedJsonBase64),
        throwsA(isA<TypeError>()),
      );
    });
  });
}
