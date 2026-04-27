// test/widgets/multiple_choice_view_test.dart

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ucode/model/exercises_model.dart';
import 'package:ucode/view/exercises/widgets/custom_option_button.dart';
import 'package:ucode/view/exercises/widgets/multiple_choice_view.dart';
import 'package:ucode/widgets/custom_button.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final _mockExercise = ExercisesModel(
  id: '140248cb-877c-4155-8df3-c13737e5b33c',
  levelId: 'db0e4320-c943-4996-b370-561029829ed2',
  problemStatement: 'What is an Array?',
  type: 'multiple-choice',
  options: [
    'An error',
    'A list of elements of the same type',
    'A function',
    'A type of text',
  ],
  correctAnswerIndex: 1,
);

void main() {
  group('MultipleChoiceView', () {
    testWidgets('Must render all options', (tester) async {
      await tester.pumpWidget(
        ProviderScope(
          child: MaterialApp(
            home: MultipleChoiceView(
              exercise: _mockExercise,
              progress: 0,
              onNext: () {},
            ),
          ),
        ),
      );

      expect(find.byType(CustomOptionButton), findsNWidgets(4));
      expect(find.text('An error'), findsOneWidget);
      expect(find.text('A list of elements of the same type'), findsOneWidget);
      expect(find.text('A function'), findsOneWidget);
      expect(find.text('A type of text'), findsOneWidget);
    });

    testWidgets('Must call onNext when correct answer is submitted', (
      tester,
    ) async {
      bool nextCalled = false;

      await tester.pumpWidget(
        ProviderScope(
          child: MaterialApp(
            home: MultipleChoiceView(
              exercise: _mockExercise,
              progress: 0,
              onNext: () => nextCalled = true,
            ),
          ),
        ),
      );

      await tester.tap(find.text('A list of elements of the same type'));
      await tester.pump();
      await tester.tap(find.byType(CustomButton));
      await tester.pump();

      expect(nextCalled, isTrue);
    });
  });
}
