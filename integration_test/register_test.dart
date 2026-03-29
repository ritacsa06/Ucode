import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:ucode/main.dart' as app;

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('Registo de utilizador com sucesso', (tester) async {
    app.main();
    await tester.pumpAndSettle(const Duration(seconds: 3));

    final timestamp = DateTime.now().millisecondsSinceEpoch;
    final testEmail = 'test_$timestamp@ucode.test';

    await tester.enterText(find.byKey(const Key('nameField')), 'Test User');
    await tester.pumpAndSettle();
    await tester.enterText(find.byKey(const Key('emailField')), testEmail);
    await tester.pumpAndSettle();
    await tester.enterText(find.byKey(const Key('passwordField')), 'Test1234!');
    await tester.pumpAndSettle();

    // Tap pelo texto do botão
    await tester.tap(find.text('Start Learning!'));
    await tester.pumpAndSettle(const Duration(seconds: 5));

    expect(find.text('Error creating the account'), findsNothing);
    expect(find.text('Email already registred'), findsNothing);
  });
}
