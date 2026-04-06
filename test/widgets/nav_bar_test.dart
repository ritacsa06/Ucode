import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ucode/app/main_screen.dart';

void main() {
  group('NavBar Acceptance Tests', () {
    testWidgets('Must show correct page when clicking icons of NavBar', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(const MaterialApp(home: MainScreen()));

      expect(
        find.text('Learn'),
        findsOneWidget,
        reason: 'Should start on Learn tab',
      );
      expect(find.text('Leaderboard'), findsNothing);

      final rankingButton = find.byType(GestureDetector).at(1);
      await tester.tap(rankingButton);

      await tester.pump();

      expect(
        find.text('Leaderboard'),
        findsOneWidget,
        reason: 'Should swicth to Leaderboard after click',
      );
      expect(find.text('Learn'), findsNothing);

      final profileBtn = find.byType(GestureDetector).at(2);
      await tester.tap(profileBtn);
      await tester.pump();

      expect(
        find.text('Profile'),
        findsOneWidget,
        reason: 'Should swicth to Profile after click',
      );
    });

    testWidgets('Check if color of the icon changes when selected', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(const MaterialApp(home: MainScreen()));

      final learnIcon = tester.widget<ImageIcon>(find.byType(ImageIcon).at(0));
      expect(learnIcon.color, Colors.white);

      final rankingIcon = tester.widget<ImageIcon>(
        find.byType(ImageIcon).at(1),
      );
      expect(rankingIcon.color, Colors.white70);
    });
  });
}
