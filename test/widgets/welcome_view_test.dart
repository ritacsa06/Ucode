import 'package:flutter_test/flutter_test.dart';
import 'package:flutter/material.dart';
import 'package:ucode/view/welcome/welcome_view.dart';

void main() {
  testWidgets('Deve navegar para a página de registo ao clicar no link', (WidgetTester tester) async {
    await tester.pumpWidget(MaterialApp(
      routes: {
        '/register': (context) => const Scaffold(body: Text('Página de Registo')),
      },
      home: const WelcomeView(),
    ));
    final registerLink = find.text('Register here');

    await tester.scrollUntilVisible(registerLink, 500);
    
    await tester.pumpAndSettle();

    await tester.tap(registerLink);
    await tester.pumpAndSettle(); 

    expect(find.text('Página de Registo'), findsOneWidget);
  });
}