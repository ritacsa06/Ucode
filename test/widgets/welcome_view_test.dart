import 'package:flutter_test/flutter_test.dart';
import 'package:flutter/material.dart';
import 'package:ucode/view/welcome/welcome_view.dart';
import 'package:ucode/widgets/custom_button.dart';

void main() {
  group("Welcome page view tests", () {
    testWidgets(
      'Must navigate to the register page when clicking "Register here"',
      (WidgetTester tester) async {
        await tester.pumpWidget(
          MaterialApp(
            routes: {
              '/register': (context) =>
                  const Scaffold(body: Text('Página de Registo')),
            },
            home: const WelcomeView(),
          ),
        );
        final registerLink = find.text('Register here');

        await tester.scrollUntilVisible(registerLink, 500);

        await tester.pumpAndSettle();

        await tester.tap(registerLink);
        await tester.pumpAndSettle();

        expect(find.text('Página de Registo'), findsOneWidget);
      },
    );

    testWidgets(
      'Must navigate to the register page when clicking "Register here"',
      (WidgetTester tester) async {
        await tester.pumpWidget(
          MaterialApp(
            routes: {
              '/login': (context) =>
                  const Scaffold(body: Text('Página de Login')),
            },
            home: const WelcomeView(),
          ),
        );
        final loginLink = find.byType(CustomButton);

        await tester.scrollUntilVisible(loginLink, 500);

        await tester.pumpAndSettle();

        await tester.tap(loginLink);
        await tester.pumpAndSettle();

        expect(find.text('Página de Login'), findsOneWidget);
      },
    );

    testWidgets('Must render all elements without error', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(const MaterialApp(home: WelcomeView()));

      expect(find.byType(Image), findsWidgets);

      expect(find.text('Find Unity in Code'), findsOneWidget);

      expect(find.text('Don’t have an account yet?'), findsOneWidget);

      expect(find.byType(CustomButton), findsOneWidget);
    });
  });

  testWidgets('Must not show overflow error on small devices', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(320, 568);
    tester.view.devicePixelRatio = 1.0;

    addTearDown(tester.view.resetPhysicalSize);

    await tester.pumpWidget(const MaterialApp(home: WelcomeView()));

    expect(tester.takeException(), isNull);

    final registerLink = find.text('Register here');
    await tester.scrollUntilVisible(registerLink, 500);
    expect(registerLink, findsOneWidget);
  });
}
