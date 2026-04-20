import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ucode/view/exercises/widgets/custom_option_button.dart';

void main() {
  group('CustomOptionButton', () {
    testWidgets('Must render with correct text', (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: CustomOptionButton(
              text: 'Option A',
              buttonColor: Colors.green,
              onPressed: () {},
            ),
          ),
        ),
      );

      expect(find.text('Option A'), findsOneWidget);
    });

    testWidgets('Must call onPressed when tapped', (tester) async {
      bool pressed = false;

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: CustomOptionButton(
              text: 'Option A',
              buttonColor: Colors.green,
              onPressed: () => pressed = true,
            ),
          ),
        ),
      );

      await tester.tap(find.byType(CustomOptionButton));
      expect(pressed, isTrue);
    });
  });
}
