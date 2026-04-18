import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:ucode/view/login/login_view.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('Login screen shows validation message after submit', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(home: LoginScreen(onLoginSuccess: () => const SizedBox())),
    );
    await tester.pumpAndSettle();

    final fields = find.byType(TextField);
    expect(fields, findsNWidgets(2));

    await tester.enterText(fields.at(0), 'test@ucode.test');
    await tester.enterText(fields.at(1), 'Test1234!');
    await tester.pumpAndSettle();

    await tester.tap(find.text('Login'));
    await tester.pump();

    expect(find.text('Please fill all the forms'), findsOneWidget);
  });
}
