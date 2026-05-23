import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ucode/app/main_screen.dart';
import 'package:ucode/providers/current_language_provider.dart';
import 'package:ucode/providers/current_user_level_provider.dart';
import 'package:ucode/view/level_path/level_path_view.dart';
import 'package:ucode/view/profile/profile_view.dart';

import 'package:ucode/model/language_model.dart';
import 'package:ucode/model/level_model.dart';
import 'package:ucode/providers/all_levels_provider.dart';
import 'package:ucode/view/ranking/ranking_view.dart';

void main() {
  group('NavBar Acceptance Tests', () {
    final mockLang = LanguageModel(id: 'p1', name: 'Python');
    final mockLvl = LevelModel(
      id: 'l1',
      order: 1,
      experience: 10,
      languageId: 'p1',
    );

    final commonOverrides = [
      currentLanguageProvider.overrideWith((ref) => mockLang),
      currentUserLevelProvider.overrideWith((ref) => mockLvl),
      allLevelsProvider('p1').overrideWith((ref) => [mockLvl]),
    ];

    testWidgets(
      'Deve mostrar a página correta ao clicar nos ícones da NavBar',
      (WidgetTester tester) async {
        await tester.pumpWidget(
          ProviderScope(
            overrides: commonOverrides,
            child: const MaterialApp(home: MainScreen()),
          ),
        );

        await tester.pump();

        // Tap on ranking icon (index 1)
        final rankingIcon = find.byType(ImageIcon).at(1);
        await tester.tap(rankingIcon);
        await tester.pump();
        expect(find.byType(RankingView), findsOneWidget);

        // Tap on profile icon (index 2)
        final profileIcon = find.byType(ImageIcon).at(2);
        await tester.tap(profileIcon);
        await tester.pump();
        expect(find.byType(ProfileView), findsOneWidget);

        // Tap back on learn icon (index 0)
        final learnIcon = find.byType(ImageIcon).at(0);
        await tester.tap(learnIcon);
        await tester.pump();
        expect(find.byType(LevelPathView), findsOneWidget);
      },
    );

    testWidgets('Verifica se a cor do ícone muda quando selecionado', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(
        ProviderScope(
          overrides: commonOverrides,
          child: const MaterialApp(home: MainScreen()),
        ),
      );

      await tester.pump();

      // Check first icon is selected (opaque)
      final learnIcon = tester.widget<ImageIcon>(find.byType(ImageIcon).at(0));
      expect(learnIcon.color!.a, equals(1.0)); // Totalmente opaco

      // Check second icon is not selected (less opaque)
      final rankingIcon = tester.widget<ImageIcon>(
        find.byType(ImageIcon).at(1),
      );
      expect(rankingIcon.color!.a, lessThan(1.0));

      // Tap on ranking icon to select it
      await tester.tap(find.byType(ImageIcon).at(1));
      await tester.pump();

      // Now ranking icon should be selected
      final rankingIconAfter = tester.widget<ImageIcon>(
        find.byType(ImageIcon).at(1),
      );
      expect(rankingIconAfter.color!.a, equals(1.0));

      // Learn icon should no longer be selected
      final learnIconAfter = tester.widget<ImageIcon>(
        find.byType(ImageIcon).at(0),
      );
      expect(learnIconAfter.color!.a, lessThan(1.0));
    });
  });
}
