import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ucode/model/language_model.dart';
import 'package:ucode/view/select_language/language_selection_screen.dart';

void main() {
  group('SelectLanguage route and screen', () {
    testWidgets('navigates without args and shows onboarding header', (
      WidgetTester tester,
    ) async {
      final binding = TestWidgetsFlutterBinding.ensureInitialized();
      await binding.setSurfaceSize(const Size(1080, 1920));
      addTearDown(() async {
        await binding.setSurfaceSize(null);
      });
      final app = MaterialApp(
        home: Builder(
          builder: (context) => ElevatedButton(
            onPressed: () =>
                Navigator.pushReplacementNamed(context, '/select_language'),
            child: const Text('Go'),
          ),
        ),
        onGenerateRoute: (settings) {
          if (settings.name == '/select_language') {
            final arguments = settings.arguments;
            final LanguageModel? language =
                arguments is ({LanguageModel language})
                ? arguments.language
                : null;
            return MaterialPageRoute(
              builder: (context) => LanguageSelectionScreen(language: language),
            );
          }
          return null;
        },
      );

      await tester.pumpWidget(app);

      await tester.tap(find.text('Go'));
      await tester.pumpAndSettle();

      expect(
        find.text('Please select a language\nto start your journey!'),
        findsOneWidget,
      );
    });

    testWidgets('navigates with args shows continue header and preselects', (
      WidgetTester tester,
    ) async {
      final binding = TestWidgetsFlutterBinding.ensureInitialized();
      await binding.setSurfaceSize(const Size(1080, 1920));
      addTearDown(() async {
        await binding.setSurfaceSize(null);
      });
      final language = LanguageModel(
        id: 'c56f96a0-1085-46ad-ac21-88754b0d0bf6',
        name: 'Python',
      );

      final app = MaterialApp(
        home: Builder(
          builder: (context) => ElevatedButton(
            onPressed: () => Navigator.pushReplacementNamed(
              context,
              '/select_language',
              arguments: (language: language),
            ),
            child: const Text('Go'),
          ),
        ),
        onGenerateRoute: (settings) {
          if (settings.name == '/select_language') {
            final arguments = settings.arguments;
            final LanguageModel? lang = arguments is ({LanguageModel language})
                ? arguments.language
                : null;
            return MaterialPageRoute(
              builder: (context) => LanguageSelectionScreen(language: lang),
            );
          }
          return null;
        },
      );

      await tester.pumpWidget(app);

      await tester.tap(find.text('Go'));
      await tester.pumpAndSettle();

      expect(
        find.text('Please select a language\nto continue learning!'),
        findsOneWidget,
      );

      // Verify that the Python button is preselected by checking the container color
      final textFinder = find.text('Python');
      expect(textFinder, findsOneWidget);

      final animatedFinder = find.ancestor(
        of: textFinder,
        matching: find.byType(AnimatedContainer),
      );
      expect(animatedFinder, findsOneWidget);

      final AnimatedContainer container = tester.widget(animatedFinder);
      final decoration = container.decoration as BoxDecoration?;
      expect(decoration?.color, const Color(0xFF2A4A8A));
    });
  });
}
