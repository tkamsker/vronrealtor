import 'package:shared_preferences/shared_preferences.dart';

class AuthRepository {
  static const String _authCodeKey = 'auth_code';

  Future<void> saveAuthCode(String authCode) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_authCodeKey, authCode);
  }

  Future<String?> getAuthCode() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_authCodeKey);
  }

  Future<void> deleteAuthCode() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_authCodeKey);
  }

  Future<bool> isSignedIn() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.containsKey(_authCodeKey);
  }
}
