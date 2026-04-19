import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ucode/widgets/custom_button.dart';

void main() {
  group('CustomButton Widget Tests', () {
    testWidgets('Must render the correct text and colors', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: CustomButton(
              text: 'Ucode',
              width: 200,
              height: 90,
              buttonColor: Colors.yellow,
              textColor: Colors.blue,
              onPressed: null,
            ),
          ),
        ),
      );

      expect(find.text('Ucode'), findsOneWidget);

      final button = tester.widget<ElevatedButton>(find.byType(ElevatedButton));

      expect(button.style?.backgroundColor?.resolve({}), Colors.yellow);

      final textWidget = tester.widget<Text>(find.byType(Text));

      expect(textWidget.style?.color, Colors.blue);
    });

    testWidgets('Must trigger onPressed when called', (
      WidgetTester tester,
    ) async {
      bool pressed = false;

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: CustomButton(
              text: 'Ucode',
              width: 200,
              height: 90,
              buttonColor: Colors.yellow,
              textColor: Colors.blue,
              onPressed: () => pressed = true,
            ),
          ),
        ),
      );
      await tester.tap(find.byType(CustomButton));
      await tester.pump();

      expect(pressed, isTrue);
    });
  });
}
