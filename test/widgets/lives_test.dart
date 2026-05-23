import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ucode/model/level_model.dart';
import 'package:ucode/model/exercises_model.dart';
import 'package:ucode/providers/lives_provider.dart';
import 'package:ucode/providers/exercises_provider.dart';
import 'package:ucode/view/exercises/exercises_view.dart';

class TestLivesNotifier extends LivesNotifier {
  final int initial;

  TestLivesNotifier(this.initial);

  @override
  int build() => initial;
}

void main() {
  final mockLevel = LevelModel(
    id: 'ed387403-f850-427a-8755-7fa617f279bc',
    languageId: '9e9b8249-9dab-4cf7-87b4-7b77e9c75faf',
    order: 2,
    experience: 25,
  );

  final mockExercise = ExercisesModel(
    id: '0556b268-94c9-4898-9ea3-72373b94317d',
    levelId: mockLevel.id,
    type: 'true_false',
    problemStatement: "The 'bool' type stores text.",
    options: ['TRUE', 'FALSE'],
    correctAnswerIndex: 1,
  );

  testWidgets('Lives Widget Test: Decrement on wrong answer and reset logic', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          exercisesProvider((
            levelOrder: mockLevel.order,
            languageName: 'Dart',
          )).overrideWith((ref) async => [mockExercise]),

          // 1. CORREÇÃO: O utilizador começa o nível com 3 vidas
          livesProvider.overrideWith(() => TestLivesNotifier(3)),
        ],
        child: MaterialApp(
          home: Consumer(
            builder: (context, ref, child) {
              final lives = ref.watch(livesProvider);

              return Scaffold(
                body: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text('$lives', key: const Key('homeLives')),
                    const SizedBox(height: 16),
                    ElevatedButton(
                      onPressed: () {
                        Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (_) => ExercisesView(
                              level: mockLevel,
                              language: 'Dart',
                            ),
                          ),
                        );
                      },
                      child: const Text('Start'),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ),
    );

    await tester.pumpAndSettle();

    expect(find.text('Start'), findsOneWidget);

    await tester.tap(find.text('Start'));
    await tester.pumpAndSettle();

    expect(find.text('3'), findsOneWidget);

    final wrongOption = find.text('TRUE');
    await tester.tap(wrongOption);
    await tester.pump();

    final submitButton = find.text('Submit');
    await tester.tap(submitButton);

    await tester.pumpAndSettle(const Duration(seconds: 2));

    expect(find.text('2'), findsOneWidget);
    expect(find.text('3'), findsNothing);
  });
}
