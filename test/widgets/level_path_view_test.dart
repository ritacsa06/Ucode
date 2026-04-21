import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ucode/providers/current_language_provider.dart';
import 'package:ucode/providers/current_user_level_provider.dart';
import 'package:ucode/view/level_path/level_path_view.dart';
import 'package:ucode/view/level_path/widgets/button.dart';

import 'package:ucode/model/language_model.dart';
import 'package:ucode/model/level_model.dart';
import 'package:ucode/providers/all_levels_provider.dart';

void main() {
  testWidgets('LevelPathView deve renderizar lista de níveis e appBar', (
    WidgetTester tester,
  ) async {
    // Define um tamanho de ecrã padrão
    tester.view.physicalSize = const Size(1080, 1920);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(() => tester.view.resetPhysicalSize());

    final mockLanguage = LanguageModel(id: 'lang-123', name: 'Python');
    final mockCurrentLevel = LevelModel(
      id: 'lvl-1',
      order: 1,
      experience: 10,
      languageId: 'lang-123',
    );

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          currentLanguageProvider.overrideWith((ref) => mockLanguage),
          currentUserLevelProvider.overrideWith((ref) => mockCurrentLevel),
          allLevelsProvider('lang-123').overrideWith(
            (ref) => [
              mockCurrentLevel,
              LevelModel(
                id: 'lvl-2',
                order: 2,
                experience: 20,
                languageId: 'lang-123',
              ),
            ],
          ),
        ],
        child: const MaterialApp(home: Scaffold(body: LevelPathView())),
      ),
    );

    await tester.pumpAndSettle();

    // Verificações
    expect(find.textContaining('Ready to learn?'), findsOneWidget);
    expect(find.textContaining('Python'), findsOneWidget);

    expect(find.byType(Button, skipOffstage: false), findsAtLeastNWidgets(1));
  });
}
