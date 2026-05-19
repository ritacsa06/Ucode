import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ucode/view/congratulations/congratulations_view.dart';
import 'package:ucode/model/level_model.dart';

void main() {
  testWidgets('CongratulationsView shows texts and buttons', (
    WidgetTester tester,
  ) async {
    final level = LevelModel(
      id: '1',
      languageId: 'en',
      order: 1,
      experience: 50,
    );

    await tester.pumpWidget(
      ProviderScope(
        child: MaterialApp(
          home: CongratulationsView(language: 'en', level: level),
        ),
      ),
    );

    await tester.pumpAndSettle();

    expect(find.text('Congratulations!'), findsOneWidget);
    expect(find.text('You have completed the level!'), findsOneWidget);
    expect(find.text('+50 XP'), findsOneWidget);
    expect(find.text('Next Level'), findsOneWidget);
    expect(find.text('Go back to home page'), findsOneWidget);
  });
}
