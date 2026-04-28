// test/widgets/true_or_false_view_test.dart

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ucode/model/exercises_model.dart';
import 'package:ucode/view/exercises/widgets/true_or_false_option_button.dart';
import 'package:ucode/view/exercises/widgets/true_or_false_view.dart';
import 'package:ucode/widgets/custom_button.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final _mockExercise = ExercisesModel(
  id: '0556b268-94c9-4898-9ea3-72373b94317d',
  levelId: 'ed387403-f850-427a-8755-7fa617f279bc',
  problemStatement: "The 'bool' type stores text.",
  type: 'true_false',
  options: ['TRUE', 'FALSE'],
  correctAnswerIndex: 1,
);

void main() {
  group('TrueOrFalseView', () {
    testWidgets('Must render problem statement and both options', (
      tester,
    ) async {
      await tester.pumpWidget(
        ProviderScope(
          child: MaterialApp(
            home: TrueOrFalseView(
              exercise: _mockExercise,
              progress: 0,
              onNext: () {},
            ),
          ),
        ),
      );

      expect(find.text("The 'bool' type stores text."), findsOneWidget);
      expect(find.text('TRUE'), findsOneWidget);
      expect(find.text('FALSE'), findsOneWidget);
      expect(find.byType(TrueOrFalseOptionButton), findsNWidgets(2));
    });

    testWidgets('Must select option when tapped', (tester) async {
      await tester.pumpWidget(
        ProviderScope(
          child: MaterialApp(
            home: TrueOrFalseView(
              exercise: _mockExercise,
              progress: 0,
              onNext: () {},
            ),
          ),
        ),
      );

      await tester.tap(find.text('FALSE'));
      await tester.pump();

      final buttons = tester
          .widgetList<TrueOrFalseOptionButton>(
            find.byType(TrueOrFalseOptionButton),
          )
          .toList();

      expect(buttons[0].buttonColor, const Color.fromRGBO(104, 182, 152, 1.0));
      expect(buttons[1].buttonColor, const Color.fromRGBO(28, 69, 56, 1.0));
    });

    testWidgets('Must call onNext when correct answer is submitted', (
      tester,
    ) async {
      bool nextCalled = false;

      await tester.pumpWidget(
        ProviderScope(
          child: MaterialApp(
            home: TrueOrFalseView(
              exercise: _mockExercise,
              progress: 0,
              onNext: () => nextCalled = true,
            ),
          ),
        ),
      );

      await tester.tap(find.text('FALSE'));
      await tester.pump();
      await tester.tap(find.byType(CustomButton));
      await tester.pump();

      expect(nextCalled, isTrue);
    });
  });
}
