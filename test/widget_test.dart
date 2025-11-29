import 'package:flutter_test/flutter_test.dart';

import 'package:vrone_realtor/main.dart';
import 'package:vrone_realtor/features/auth/presentation/login_screen.dart'; // Import LoginScreen for finding it after navigation

void main() {
  testWidgets(
    'App displays SplashScreen initially then transitions to LoginScreen',
    (WidgetTester tester) async {
      // Build our app and trigger a frame.
      await tester.pumpWidget(const VroneRealtorApp());

      // Verify that our SplashScreen is shown.
      expect(find.byType(SplashScreen), findsOneWidget);

      // Advance time by the duration of the splash screen timer and let all animations complete.
      await tester.pumpAndSettle(const Duration(seconds: 3));

      // Verify that SplashScreen is no longer present and LoginScreen is displayed.
      expect(find.byType(SplashScreen), findsNothing);
      expect(find.byType(LoginScreen), findsOneWidget);
    },
  );
}
