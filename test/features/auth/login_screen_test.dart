import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:vrone_realtor/features/auth/presentation/login_screen.dart';

void main() {
  group('LoginScreen', () {
    testWidgets('LoginScreen renders and displays the background image', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(
        const ProviderScope(child: MaterialApp(home: LoginScreen())),
      );

      // Verify that LoginScreen is rendered
      expect(find.byType(LoginScreen), findsOneWidget);

      // Verify that the background image is displayed
      expect(find.byType(Image), findsOneWidget);
      expect(
        find.byKey(const Key('login_screen_placeholder_text')),
        findsOneWidget,
      );
    });
  });
}
