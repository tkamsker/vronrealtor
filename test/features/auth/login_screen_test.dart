import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:vrone_realtor/features/auth/domain/auth_notifier.dart';
import 'package:vrone_realtor/features/auth/presentation/login_screen.dart';

import 'mock_auth_notifier.dart';

void main() {
  group('LoginScreen', () {
    testWidgets('renders form elements when unauthenticated', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            // Override the real provider with our mock, providing a predictable state
            authNotifierProvider.overrideWith(
              (ref) => MockAuthNotifier(
                AuthState(status: AuthStatus.unauthenticated),
              ),
            ),
          ],
          child: const MaterialApp(home: LoginScreen()),
        ),
      );

      // Verify that the "Continue" button with text is displayed
      expect(find.widgetWithText(ElevatedButton, 'Continue'), findsOneWidget);
      // Verify other UI elements
      expect(find.byType(TextField), findsNWidgets(2));
    });

    testWidgets('shows loading indicator when authenticating', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            // Override the real provider with a loading state
            authNotifierProvider.overrideWith(
              (ref) => MockAuthNotifier(AuthState(status: AuthStatus.unknown)),
            ),
          ],
          child: const MaterialApp(home: LoginScreen()),
        ),
      );

      // Verify that the loading indicator is displayed inside the button
      expect(
        find.descendant(
          of: find.byType(ElevatedButton),
          matching: find.byType(CircularProgressIndicator),
        ),
        findsOneWidget,
      );
    });
  });
}
