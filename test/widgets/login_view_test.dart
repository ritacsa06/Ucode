import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart'; // 1. Add this import
import 'package:ucode/app/main_screen.dart';
import 'package:ucode/view/login/login_view.dart';
import 'package:ucode/widgets/custom_text_field.dart';
import 'package:ucode/widgets/custom_button.dart';

void main() {
  group('Login screen tests', () {
    testWidgets(
      'Must navigate to the register page when clicking "Register here"',
      (WidgetTester tester) async {
        await tester.pumpWidget(
          ProviderScope(
            // 2. Wrap with ProviderScope
            child: MaterialApp(
              routes: {
                '/register': (context) =>
                    const Scaffold(body: Text('Página de Registo')),
              },
              home: LoginScreen(onLoginSuccess: () => const MainScreen()),
            ),
          ),
        );

        final registerLink = find.byKey(const Key('register_button'));

        await tester.scrollUntilVisible(
          registerLink,
          500,
          scrollable: find.byType(Scrollable).last,
        );
        await tester.pumpAndSettle();

        await tester.tap(registerLink);
        await tester.pumpAndSettle();

        expect(find.text('Página de Registo'), findsOneWidget);
      },
    );

    testWidgets('Must render all elements without error', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(
        ProviderScope(
          // 2. Wrap with ProviderScope
          child: MaterialApp(
            home: LoginScreen(onLoginSuccess: () => const MainScreen()),
          ),
        ),
      );

      expect(find.byType(Image), findsWidgets);
      expect(find.byType(CustomTextField), findsAtLeast(2));
      expect(find.byType(CustomButton), findsOneWidget);
    });

    testWidgets('Must not show overflow error on small devices', (
      WidgetTester tester,
    ) async {
      tester.view.physicalSize = const Size(320, 568);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);

      await tester.pumpWidget(
        ProviderScope(
          // 2. Wrap with ProviderScope
          child: MaterialApp(
            home: LoginScreen(onLoginSuccess: () => const MainScreen()),
          ),
        ),
      );

      expect(tester.takeException(), isNull);

      final registerLink = find.text('Register here');

      await tester.scrollUntilVisible(
        registerLink,
        500,
        scrollable: find.byType(Scrollable).last,
      );

      expect(registerLink, findsOneWidget);
    });
  });
}
