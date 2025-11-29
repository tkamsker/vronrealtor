import 'package:vrone_realtor/features/auth/data/auth_repository.dart';
import 'package:vrone_realtor/features/auth/domain/auth_notifier.dart';

// A fake repository that does nothing, to satisfy the AuthNotifier dependency.
class FakeAuthRepository implements AuthRepository {
  @override
  Future<void> deleteAuthCode() async {}

  @override
  Future<String?> getAuthCode() async => null;

  @override
  Future<bool> isSignedIn() async => false;

  @override
  Future<void> saveAuthCode(String authCode) async {}
}

// The mock notifier extends the real one, so it's a valid subtype.
class MockAuthNotifier extends AuthNotifier {
  MockAuthNotifier(AuthState initialState) : super(FakeAuthRepository()) {
    // Immediately set the desired initial state after the super constructor.
    state = initialState;
  }

  // Override initializeAuth to do nothing, preventing async operations in tests.
  @override
  Future<void> initializeAuth() async {
    return;
  }
}
