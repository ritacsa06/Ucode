// integration_test/profile_flow_test.dart
//
// Tests the real profile flow:
// - Register a new user and complete onboarding
// - Open the profile tab from the bottom navigation
// - Log out and return to welcome

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:ucode/app/main_screen.dart';
import 'package:ucode/view/profile/profile_view.dart';

import 'flow_test_helpers.dart';
import 'google_fonts_test_helper.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  configureGoogleFontsForIntegrationTests();

  testWidgets('Logout leva à WelcomeView', (tester) async {
    await launchFreshApp(tester);

    await startRegisterFlow(
      tester,
      name: 'Profile Flow User',
      email: uniqueTestEmail('profile'),
      password: kTestPassword,
    );

    await completeOnboardingToHome(tester);
    expect(find.byType(MainScreen), findsOneWidget);

    await tester.tap(find.byKey(const Key('profileTab')));
    await tester.pumpAndSettle();

    expect(find.byType(ProfileView), findsOneWidget);

    await tester.tap(find.byKey(const Key('logoutButton')));
    await tester.pumpAndSettle(const Duration(seconds: 3));

    expect(find.text('Sign In'), findsOneWidget);
  });
}
