import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:ucode/app/main_screen.dart';

import 'flow_test_helpers.dart';
import 'google_fonts_test_helper.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  configureGoogleFontsForIntegrationTests();

  testWidgets('Login com sucesso leva ao MainScreen', (tester) async {
    await launchFreshApp(tester);

    await startLoginFlow(
      tester,
      email: 'goncalo@example.com',
      password: '123456',
    );

    expect(find.byType(MainScreen), findsOneWidget);
  });

  testWidgets('Login com credenciais erradas mostra erro', (tester) async {
    await launchFreshApp(tester);

    await tester.tap(find.text('Sign In'));
    await tester.pumpAndSettle();

    await tester.enterText(
      find.byKey(const Key('loginEmailField')),
      'wrong@ucode.test',
    );
    await tester.pumpAndSettle();
    await tester.enterText(
      find.byKey(const Key('loginPasswordField')),
      'wrongpassword',
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text('Login'));
    await tester.pump(const Duration(milliseconds: 300));

    expect(find.byType(MainScreen), findsNothing);
  });
}
