import 'package:fake_async/fake_async.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:vrone_realtor/features/auth/domain/auth_notifier.dart';
import 'package:vrone_realtor/main.dart';
import 'package:vrone_realtor/features/auth/presentation/login_screen.dart';
import 'features/auth/mock_auth_notifier.dart';

void main() {
  testWidgets(
    'App displays SplashScreen initially then transitions to LoginScreen',
    (WidgetTester tester) async {
      fakeAsync((async) async {
        // Wrap in fakeAsync
        await tester.pumpWidget(
          ProviderScope(
            overrides: [
              authNotifierProvider.overrideWith(
                (ref) =>
                    MockAuthNotifier(AuthState(status: AuthStatus.unauthenticated)),
              )
            ],
            child: const VroneRealtorApp(),
          ),
        );

        // SplashScreen is shown initially
        expect(find.byType(SplashScreen), findsOneWidget);
        expect(find.byType(LoginScreen), findsNothing);

        // Elapse time to trigger the timer in SplashScreen
        async.elapse(const Duration(seconds: 4));

        // Pump the frame to process the navigation triggered by the timer
        await tester.pump();

        // Now the LoginScreen should be visible
        expect(find.byType(SplashScreen), findsNothing);
        expect(find.byType(LoginScreen), findsOneWidget);
      });
    },
  );
}
