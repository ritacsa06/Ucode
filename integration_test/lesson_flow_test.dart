// integration_test/lesson_flow_test.dart
//
// Tests the real lesson path:
// - Register a new user and reach home
// - Open the first level
// - Finish the theory pages
// - Answer each exercise correctly and return to home

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:ucode/app/main_screen.dart';
import 'package:ucode/view/exercises/exercises_view.dart';
import 'package:ucode/view/exercises/widgets/multiple_choice_view.dart';
import 'package:ucode/view/exercises/widgets/true_or_false_view.dart';
import 'package:ucode/view/theory/theory_view.dart';

import 'flow_test_helpers.dart';
import 'google_fonts_test_helper.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  configureGoogleFontsForIntegrationTests();

  Future<void> finishTheory(WidgetTester tester) async {
    while (find.byType(TheoryView).evaluate().isNotEmpty) {
      await tester.tap(find.byKey(const Key('lessonNextButton')));
      await tester.pumpAndSettle();
    }
  }

  String currentExerciseProblemStatement(
    WidgetTester tester,
    List<Map<String, dynamic>> exercises,
  ) {
    final visibleTexts = tester.widgetList<Text>(find.byType(Text));

    for (final textWidget in visibleTexts) {
      final text = textWidget.data;
      if (text == null) {
        continue;
      }

      final isExercisePrompt = exercises.any(
        (exercise) => exercise['problem_statement'] == text,
      );

      if (isExercisePrompt) {
        return text;
      }
    }

    throw StateError('Could not find the current exercise prompt on screen.');
  }

  Future<void> answerExercisesCorrectly(
    WidgetTester tester,
    List<Map<String, dynamic>> exercises,
  ) async {
    while (find.byType(MultipleChoiceView).evaluate().isNotEmpty ||
        find.byType(TrueOrFalseView).evaluate().isNotEmpty) {
      final prompt = currentExerciseProblemStatement(tester, exercises);
      final exercise = exercises.firstWhere(
        (item) => item['problem_statement'] == prompt,
      );

      final content = Map<String, dynamic>.from(exercise['content'] as Map);
      final answerIndex = content['answer_index'] as int;

      await tester.tap(find.byKey(ValueKey('exerciseOption-$answerIndex')));
      await tester.pumpAndSettle();

      await tester.tap(find.byKey(const Key('exerciseSubmitButton')));
      await tester.pumpAndSettle(const Duration(seconds: 2));
    }
  }

  testWidgets('The first level can be completed end to end', (tester) async {
    await launchFreshApp(tester);

    await startRegisterFlow(
      tester,
      name: 'Lesson Flow User',
      email: uniqueTestEmail('lesson'),
      password: kTestPassword,
    );

    await completeOnboardingToHome(tester);
    expect(find.byType(MainScreen), findsOneWidget);

    await tester.tap(find.byKey(const ValueKey('levelButton-1')));
    await tester.pumpAndSettle();

    expect(find.byType(TheoryView), findsOneWidget);

    await finishTheory(tester);
    expect(find.byType(ExercisesView), findsOneWidget);

    final exercisesResponse = await Supabase.instance.client
        .from('exercises')
        .select('''
          problem_statement,
          type,
          content,
          level_id,
          levels!inner(
            level_order,
            languages!inner(name)
          )
        ''')
        .eq('levels.level_order', 1)
        .eq('levels.languages.name', 'Python')
        .limit(5);

    final exercises = List<Map<String, dynamic>>.from(
      exercisesResponse as List,
    );
    await answerExercisesCorrectly(tester, exercises);

    expect(find.byType(MainScreen), findsOneWidget);
  });
}
