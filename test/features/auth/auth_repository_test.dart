import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:vrone_realtor/features/auth/data/auth_repository.dart';

void main() {
  group('AuthRepository', () {
    const String testAuthCode = 'Bearer test_auth_code';

    setUp(() {
      // Mock SharedPreferences
      SharedPreferences.setMockInitialValues({});
    });

    test('saveAuthCode stores the auth code correctly', () async {
      final repository = AuthRepository();
      await repository.saveAuthCode(testAuthCode);
      final prefs = await SharedPreferences.getInstance();
      expect(prefs.getString('auth_code'), testAuthCode);
    });

    test('getAuthCode retrieves the auth code correctly', () async {
      SharedPreferences.setMockInitialValues({'auth_code': testAuthCode});
      final repository = AuthRepository();
      final retrievedCode = await repository.getAuthCode();
      expect(retrievedCode, testAuthCode);
    });

    test('getAuthCode returns null if no auth code is stored', () async {
      final repository = AuthRepository();
      final retrievedCode = await repository.getAuthCode();
      expect(retrievedCode, null);
    });

    test('deleteAuthCode removes the auth code correctly', () async {
      SharedPreferences.setMockInitialValues({'auth_code': testAuthCode});
      final repository = AuthRepository();
      await repository.deleteAuthCode();
      final prefs = await SharedPreferences.getInstance();
      expect(prefs.getString('auth_code'), null);
    });

    test('isSignedIn returns true if auth code is present', () async {
      SharedPreferences.setMockInitialValues({'auth_code': testAuthCode});
      final repository = AuthRepository();
      expect(await repository.isSignedIn(), true);
    });

    test('isSignedIn returns false if no auth code is present', () async {
      final repository = AuthRepository();
      expect(await repository.isSignedIn(), false);
    });
  });
}
