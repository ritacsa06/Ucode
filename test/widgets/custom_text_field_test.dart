import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ucode/widgets/custom_text_field.dart';

void main() {
  group('CustomTextField widget tests', () {
    testWidgets('Must render with correct hint text', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: CustomTextField(
              hintText: 'email',
              controller: TextEditingController(),
            ),
          ),
        ),
      );

      expect(find.text('email'), findsOneWidget);
    });

    testWidgets('Must update controller when text is entered', (
      WidgetTester tester,
    ) async {
      final controller = TextEditingController();

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: CustomTextField(hintText: 'email', controller: controller),
          ),
        ),
      );

      await tester.enterText(find.byType(CustomTextField), 'test@email.com');
      expect(controller.text, 'test@email.com');
    });

    testWidgets('Must obscure text when obscureText is true', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: CustomTextField(
              hintText: 'password',
              controller: TextEditingController(),
              obscureText: true,
            ),
          ),
        ),
      );

      final textField = tester.widget<TextField>(find.byType(TextField));
      expect(textField.obscureText, isTrue);
    });

    testWidgets('Must not obscure text by default', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: CustomTextField(
              hintText: 'email',
              controller: TextEditingController(),
            ),
          ),
        ),
      );

      final textField = tester.widget<TextField>(find.byType(TextField));
      expect(textField.obscureText, isFalse);
    });

    testWidgets('Must render with correct size', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: CustomTextField(
              hintText: 'email',
              controller: TextEditingController(),
            ),
          ),
        ),
      );

      final sizedBox = tester.widget<SizedBox>(find.byType(SizedBox).first);
      expect(sizedBox.width, 290);
      expect(sizedBox.height, 50);
    });
  });
}
