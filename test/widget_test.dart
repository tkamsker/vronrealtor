import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:vrone_realtor/main.dart';

void main() {
  testWidgets('App displays SplashScreen initially', (
    WidgetTester tester,
  ) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const VroneRealtorApp());

    // Verify that our SplashScreen is shown.
    expect(find.byType(SplashScreen), findsOneWidget);
    expect(find.byType(MaterialApp), findsOneWidget);
    expect(find.byType(Scaffold), findsOneWidget);
    expect(find.byType(Center), findsOneWidget);
    expect(find.byType(Image), findsOneWidget);
  });
}
