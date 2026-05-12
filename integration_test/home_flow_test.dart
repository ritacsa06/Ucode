// integration_test/home_flow_test.dart
//
// Tests the real path into home:
// - Register a new user
// - Complete language and avatar onboarding
// - Land on the home level path

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:ucode/app/main_screen.dart';

import 'flow_test_helpers.dart';
import 'google_fonts_test_helper.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  configureGoogleFontsForIntegrationTests();

  testWidgets('Register flow lands on the home level path', (tester) async {
    await launchFreshApp(tester);

    await startRegisterFlow(
      tester,
      name: 'Home Flow User',
      email: uniqueTestEmail('home'),
      password: kTestPassword,
    );

    await completeOnboardingToHome(tester);

    expect(find.byType(MainScreen), findsOneWidget);
    expect(find.text('Ready to learn?'), findsOneWidget);
    expect(find.text('Python'), findsWidgets);
    expect(find.byKey(const ValueKey('levelButton-1')), findsOneWidget);
  });
}
