import 'dart:convert';

class AuthToken {
  final String accessToken;
  final Map<String, String> activeRoles;

  AuthToken({required this.accessToken, required this.activeRoles});

  Map<String, dynamic> toJson() {
    return {
      'MERCHANT': {'accessToken': accessToken},
      'activeRoles': activeRoles,
    };
  }

  static String toBase64(AuthToken token) {
    final jsonString = jsonEncode(token.toJson());
    return base64Encode(utf8.encode(jsonString));
  }

  factory AuthToken.fromBase64(String base64String) {
    final decodedJsonString = utf8.decode(base64Decode(base64String));
    final jsonMap = jsonDecode(decodedJsonString) as Map<String, dynamic>;
    return AuthToken(
      accessToken: jsonMap['MERCHANT']['accessToken'] as String,
      activeRoles: Map<String, String>.from(jsonMap['activeRoles'] as Map),
    );
  }
}
