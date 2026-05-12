import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:ucode/view/select_language/language_selection_screen.dart';
import 'test_main.dart' as app;
import 'google_fonts_test_helper.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  configureGoogleFontsForIntegrationTests();

  testWidgets('Registo de utilizador com sucesso', (tester) async {
    await app.main();
    await tester.pumpAndSettle(const Duration(seconds: 5));

    // Navegar para o Register — usa o texto se não houver key
    await tester.tap(find.text('Register here'));
    await tester.pumpAndSettle(const Duration(seconds: 2));

    final timestamp = DateTime.now().millisecondsSinceEpoch;
    final testEmail = 'test_$timestamp@ucode.test';

    await tester.enterText(find.byKey(const Key('nameField')), 'Test User');
    await tester.pumpAndSettle();
    await tester.enterText(find.byKey(const Key('emailField')), testEmail);
    await tester.pumpAndSettle();
    await tester.enterText(find.byKey(const Key('passwordField')), 'Test1234!');
    await tester.pumpAndSettle();

    await tester.tap(find.byKey(const Key('subitButton')));
    await tester.pumpAndSettle(const Duration(seconds: 5));

    expect(find.byType(LanguageSelectionScreen), findsOneWidget);
  });
}
