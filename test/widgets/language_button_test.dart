import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ucode/view/select_language/widgets/language_button.dart';

void main() {
  group('LanguageButton Widget Tests', () {
    testWidgets('Deve renderizar o nome da linguagem corretamente', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: LanguageButton(
              name: 'Python',
              iconPath: 'assets/icon/python.png',
              isSelected: false,
              onTap: () {},
            ),
          ),
        ),
      );

      expect(find.text('Python'), findsOneWidget);
    });

    testWidgets('Deve mudar a cor de fundo quando selecionado', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: LanguageButton(
              name: 'C++',
              iconPath: 'assets/icon/cpp.png',
              isSelected: true, // Testando estado selecionado
              onTap: () {},
            ),
          ),
        ),
      );

      final containerFinder = find.byType(AnimatedContainer);
      final container = tester.widget<AnimatedContainer>(containerFinder);
      final decoration = container.decoration as BoxDecoration;

      expect(decoration.color, const Color(0xFF2A4A8A));
    });

    testWidgets('Deve disparar o callback onTap ao ser clicado', (
      WidgetTester tester,
    ) async {
      bool foiClicado = false;

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: LanguageButton(
              name: 'HTML',
              iconPath: 'assets/icon/html.png',
              isSelected: false,
              onTap: () {
                foiClicado = true;
              },
            ),
          ),
        ),
      );

      await tester.tap(find.byType(LanguageButton));
      await tester.pump(); // Aguarda a animação

      expect(foiClicado, isTrue);
    });
  });
}
