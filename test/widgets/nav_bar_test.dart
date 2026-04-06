import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ucode/app/main_screen.dart';
import 'package:ucode/providers/current_language_provider.dart';
import 'package:ucode/providers/current_user_level_provider.dart';

void main() {
  group('NavBar Acceptance Tests', () {
    testWidgets('Must show correct page when clicking icons of NavBar', (
      WidgetTester tester,
    ) async {
      tester.view.physicalSize = const Size(1080, 1920);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() => tester.view.resetPhysicalSize());

      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            currentLanguageProvider.overrideWith((ref) => ('python', 'Python')),
            currentUserLevelProvider.overrideWith((ref) => 1),
          ],
          child: const MaterialApp(home: MainScreen()),
        ),
      );

      await tester.pumpAndSettle();

      expect(find.textContaining('Ready'), findsOneWidget);

      final rankingIcon = find.byType(ImageIcon).at(1);
      await tester.tap(rankingIcon);

      await tester.pumpAndSettle();

      expect(find.textContaining('Leaderboard'), findsOneWidget);

      final profileIcon = find.byType(ImageIcon).at(2);
      await tester.tap(profileIcon);
      await tester.pumpAndSettle();

      expect(find.textContaining('Profile'), findsOneWidget);
    });

    testWidgets('Check if color of the icon changes when selected', (
      WidgetTester tester,
    ) async {
      tester.view.physicalSize = const Size(1080, 1920);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() => tester.view.resetPhysicalSize());

      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            currentLanguageProvider.overrideWith((ref) => ('python', 'Python')),
            currentUserLevelProvider.overrideWith((ref) => 1),
          ],
          child: const MaterialApp(home: MainScreen()),
        ),
      );

      await tester.pumpAndSettle();

      final learnIcon = tester.widget<ImageIcon>(find.byType(ImageIcon).at(0));
      expect(
        learnIcon.color!.withValues(alpha: 1.0),
        Colors.white.withValues(alpha: 1.0),
      );

      final rankingIcon = tester.widget<ImageIcon>(
        find.byType(ImageIcon).at(1),
      );
      expect(rankingIcon.color!.a, lessThan(1.0));
    });
  });
}
