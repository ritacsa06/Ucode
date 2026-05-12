// integration_test/onboarding_flow_test.dart
//
// Tests the real onboarding flow:
// - Register a new account
// - Select a language
// - Select an avatar
// - Land on home

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:ucode/app/main_screen.dart';
import 'package:ucode/view/select_avatar/select_avatar_view.dart';
import 'package:ucode/view/select_language/language_selection_screen.dart';

import 'flow_test_helpers.dart';
import 'google_fonts_test_helper.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  configureGoogleFontsForIntegrationTests();

  testWidgets('Onboarding flow completo após registo', (tester) async {
    await launchFreshApp(tester);

    final testEmail = uniqueTestEmail('onboarding');

    await startRegisterFlow(
      tester,
      name: 'Test User',
      email: testEmail,
      password: kTestPassword,
    );

    expect(find.byType(LanguageSelectionScreen), findsOneWidget);

    await tester.tap(find.text('Python'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Start Learning'));
    await tester.pumpAndSettle(const Duration(seconds: 10));

    expect(find.byType(AvatarSelectionView), findsOneWidget);
    await tester.tap(find.byType(GestureDetector).first);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Start Learning'));
    await tester.pumpAndSettle(const Duration(seconds: 3));

    expect(find.byType(MainScreen), findsOneWidget);
  });
}
