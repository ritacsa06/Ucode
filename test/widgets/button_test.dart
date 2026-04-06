import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ucode/view/level_path/widgets/button.dart'; // Ajusta o path se necessário

void main() {
  group('Button Widget Tests', () {
    testWidgets('Must render the number of the level correctly', (WidgetTester tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: Button(
              level: 5,
              isCompleted: false,
              isCurrentLevel: true,
            ),
          ),
        ),
      );

      expect(find.text('5'), findsOneWidget);
      expect(find.byType(ElevatedButton), findsOneWidget);
    });

    testWidgets('Must render the completed level correctly', (WidgetTester tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: Button(
              level: 1,
              isCompleted: true,
              isCurrentLevel: false,
            ),
          ),
        ),
      );

      expect(find.text('1'), findsOneWidget);
    });

    testWidgets('Must render the unlocked button correctly', (WidgetTester tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: Button(
              level: 10,
              isCompleted: false,
              isCurrentLevel: false,
            ),
          ),
        ),
      );

      expect(find.text('10'), findsOneWidget);
    });
  });
}