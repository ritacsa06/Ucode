import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:ucode/view/theory/theory_view.dart';
import 'package:ucode/model/level_model.dart';
import 'package:ucode/model/theory_model.dart';
import 'package:ucode/providers/theory_provider.dart';
import 'package:ucode/providers/user_progress_provider.dart';

class MockUserProgressProvider extends UserProgressProvider {
  @override
  AsyncValue<void> build() => const AsyncData(null);

  @override
  Future<void> updateLevel(LevelModel level) async {
    // Mocked implementation
  }
}

void main() {
  setUpAll(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    SharedPreferences.setMockInitialValues({});
  });

  group('TheoryView Widget Tests', () {
    final mockLevel = LevelModel(
      id: '52d2239a-4cd2-44c2-974a-3cc67447a267',
      order: 1,
      experience: 20,
      languageId: '3ec15f9d-f4ff-4a41-8bc2-6ac72d751577',
    );
    const mockLanguage = 'HTML';
    final mockTheory = [
      TheoryModel(
        id: 'theory-1',
        levelId: mockLevel.id,
        title: 'Intro',
        pages: ['Lesson page 1', 'Lesson page 2'],
      ),
    ];

    // Helper widget to wrap the view with necessary providers
    Widget createTheoryTestWidget() {
      return ProviderScope(
        overrides: [
          userProgressNotifierProvider.overrideWith(
            MockUserProgressProvider.new,
          ),
          theoryProvider((
            levelOrder: mockLevel.order,
            languageName: mockLanguage,
          )).overrideWith((ref) async => mockTheory),
        ],
        child: MaterialApp(
          routes: {
            '/exercises': (context) =>
                const Scaffold(body: Text('Exercise Section')),
          },
          home: TheoryView(level: mockLevel, language: mockLanguage),
        ),
      );
    }

    group('UI Elements', () {
      testWidgets('displays first lesson page text', (
        WidgetTester tester,
      ) async {
        await tester.pumpWidget(createTheoryTestWidget());
        await tester.pumpAndSettle();
        expect(find.text('Lesson page 1'), findsOneWidget);
      });

      testWidgets('displays Continue button', (WidgetTester tester) async {
        await tester.pumpWidget(createTheoryTestWidget());
        await tester.pumpAndSettle();
        expect(find.text('Continue'), findsOneWidget);
      });

      testWidgets('does not display AppBar', (WidgetTester tester) async {
        await tester.pumpWidget(createTheoryTestWidget());
        await tester.pumpAndSettle();
        expect(find.byType(AppBar), findsNothing);
      });

      testWidgets('moves to next lesson page after tapping Continue', (
        WidgetTester tester,
      ) async {
        await tester.pumpWidget(createTheoryTestWidget());
        await tester.pumpAndSettle();

        await tester.tap(find.text('Continue'));
        await tester.pumpAndSettle();

        expect(find.text('Lesson page 2'), findsOneWidget);
        expect(find.text('Go to exercises!'), findsOneWidget);
      });
    });

    group('Navigation', () {
      testWidgets('navigates to exercises when Go to exercises! is tapped', (
        WidgetTester tester,
      ) async {
        await tester.pumpWidget(createTheoryTestWidget());
        await tester.pumpAndSettle();

        await tester.tap(find.text('Continue'));
        await tester.pumpAndSettle();

        await tester.tap(find.text('Go to exercises!'));
        await tester.pumpAndSettle();

        expect(find.text('Exercise Section'), findsOneWidget);
      });
    });
  });
}
