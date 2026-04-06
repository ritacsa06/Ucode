import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ucode/app/main_screen.dart';
import 'package:ucode/providers/current_language_provider.dart';
import 'package:ucode/providers/current_user_level_provider.dart';

void main() {
  group('NavBar Acceptance Tests', () {
    setUp(() {
      final binding = TestWidgetsFlutterBinding.ensureInitialized();
      binding.window.physicalSizeTestValue = const Size(1080, 1920);
      binding.window.devicePixelRatioTestValue = 1.0;
    });

    // Limpa depois do teste
    tearDown(() {
      final binding = TestWidgetsFlutterBinding.ensureInitialized();
      binding.window.clearPhysicalSizeTestValue();
      binding.window.clearDevicePixelRatioTestValue();
    });
    testWidgets('Must show correct page when clicking icons of NavBar', (
      WidgetTester tester,
    ) async {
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

      expect(find.text('Ready to learn?'), findsOneWidget);

      final rankingIcon = find.byWidgetPredicate(
        (widget) =>
            widget is ImageIcon &&
            widget.image is AssetImage &&
            (widget.image as AssetImage).assetName == 'assets/icon/ranking.png',
      );

      await tester.tap(rankingIcon);
      await tester.pumpAndSettle();

      expect(find.text('Leaderboard'), findsOneWidget);

      final profileIcon = find.byWidgetPredicate(
        (widget) =>
            widget is ImageIcon &&
            widget.image is AssetImage &&
            (widget.image as AssetImage).assetName == 'assets/icon/profile.png',
      );

      await tester.tap(profileIcon);
      await tester.pumpAndSettle();

      expect(find.text('Profile'), findsOneWidget);
    });
    testWidgets('Check if color of the icon changes when selected', (
      WidgetTester tester,
    ) async {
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
      expect(learnIcon.color, Colors.white);

      final rankingIcon = tester.widget<ImageIcon>(
        find.byType(ImageIcon).at(1),
      );
      expect(rankingIcon.color, Colors.white70);
    });
  });
}
