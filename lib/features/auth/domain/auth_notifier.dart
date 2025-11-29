import 'package:flutter_riverpod/flutter_riverpod.dart'; // Changed to flutter_riverpod
import 'package:vrone_realtor/features/auth/data/auth_repository.dart';
import 'package:vrone_realtor/features/auth/data/auth_model.dart'; // Import AuthToken

// Enum to represent the authentication status
enum AuthStatus { unknown, authenticated, unauthenticated }

// State for the AuthNotifier
class AuthState {
  final AuthStatus status;
  final AuthToken? authToken; // Stored parsed token
  final String? errorMessage;

  AuthState({
    this.status = AuthStatus.unknown,
    this.authToken,
    this.errorMessage,
  });

  AuthState copyWith({
    AuthStatus? status,
    AuthToken? authToken,
    String? errorMessage,
  }) {
    return AuthState(
      status: status ?? this.status,
      authToken: authToken ?? this.authToken,
      errorMessage: errorMessage,
    );
  }
}

// Notifier for managing authentication state
class AuthNotifier extends StateNotifier<AuthState> {
  final AuthRepository _authRepository;

  AuthNotifier(this._authRepository)
    : super(AuthState()); // Initialize with default state

  Future<void> initializeAuth() async {
    // Renamed to public method to call after creation
    final storedAuthCode = await _authRepository.getAuthCode();
    if (storedAuthCode != null) {
      try {
        final token = AuthToken.fromBase64(storedAuthCode);
        state = state.copyWith(
          status: AuthStatus.authenticated,
          authToken: token,
        );
      } catch (e) {
        // Handle invalid stored token
        await _authRepository.deleteAuthCode();
        state = state.copyWith(status: AuthStatus.unauthenticated);
      }
    } else {
      state = state.copyWith(status: AuthStatus.unauthenticated);
    }
  }

  Future<void> signIn(String email, String password) async {
    state = state.copyWith(status: AuthStatus.unknown, errorMessage: null);
    try {
      // TODO: Replace with actual GraphQL sign-in mutation call
      // For now, simulate success
      await Future.delayed(const Duration(seconds: 2));

      // Simulate receiving an access token from GraphQL response
      final mockAccessToken = 'mock_access_token_for_$email';
      final authToken = AuthToken(
        accessToken: mockAccessToken,
        activeRoles: {'merchants': 'MERCHANT'},
      );
      final encodedAuthCode = AuthToken.toBase64(authToken);

      await _authRepository.saveAuthCode(encodedAuthCode);
      state = state.copyWith(
        status: AuthStatus.authenticated,
        authToken: authToken,
      );
    } catch (e) {
      state = state.copyWith(
        status: AuthStatus.unauthenticated,
        errorMessage: e.toString(),
      );
    }
  }

  Future<void> signOut() async {
    state = state.copyWith(status: AuthStatus.unknown, errorMessage: null);
    try {
      // TODO: Replace with actual GraphQL sign-out mutation call
      await Future.delayed(const Duration(seconds: 1)); // Simulate network call
      await _authRepository.deleteAuthCode();
      state = state.copyWith(
        status: AuthStatus.unauthenticated,
        authToken: null,
      );
    } catch (e) {
      state = state.copyWith(errorMessage: e.toString());
    }
  }
}

// Provider for AuthRepository
final authRepositoryProvider = Provider<AuthRepository>((ref) {
  return AuthRepository();
});

// Provider for AuthNotifier
final authNotifierProvider = StateNotifierProvider<AuthNotifier, AuthState>((
  ref,
) {
  final authRepository = ref.watch(authRepositoryProvider);
  final notifier = AuthNotifier(authRepository);
  notifier.initializeAuth(); // Call initializeAuth here
  return notifier;
});
