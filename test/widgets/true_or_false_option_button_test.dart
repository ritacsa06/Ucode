import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ucode/view/exercises/widgets/true_or_false_option_button.dart';

void main() {
  group('TrueOrFalseOptionButton', () {
    testWidgets('Must render with correct text', (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: TrueOrFalseOptionButton(
              text: 'True',
              buttonColor: Colors.green,
              onPressed: () {},
            ),
          ),
        ),
      );

      expect(find.text('True'), findsOneWidget);
    });

    testWidgets('Must call onPressed when tapped', (tester) async {
      bool pressed = false;

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: TrueOrFalseOptionButton(
              text: 'True',
              buttonColor: Colors.green,
              onPressed: () => pressed = true,
            ),
          ),
        ),
      );

      await tester.tap(find.byType(TrueOrFalseOptionButton));
      expect(pressed, isTrue);
    });

    testWidgets('Must render with correct color', (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: TrueOrFalseOptionButton(
              text: 'True',
              buttonColor: Colors.red,
              onPressed: () {},
            ),
          ),
        ),
      );

      final button = tester.widget<ElevatedButton>(find.byType(ElevatedButton));
      final style = button.style!.backgroundColor!.resolve({});
      expect(style, Colors.red);
    });
  });
}
