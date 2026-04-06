import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ucode/providers/current_language_provider.dart';
import 'package:ucode/providers/current_user_level_provider.dart';
import 'package:ucode/view/level_path/level_path_view.dart';
import 'package:ucode/view/level_path/widgets/button.dart';

void main() {
  testWidgets('LevelPathView must render list of levels and appBar', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(1080, 1920);
    tester.view.devicePixelRatio = 1.0;

    addTearDown(() {
      tester.view.resetPhysicalSize();
      tester.view.resetDevicePixelRatio();
    });

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          currentLanguageProvider.overrideWith(((ref) => ('python', 'Python'))),
          currentUserLevelProvider.overrideWith((ref) => 1),
        ],
        child: const MaterialApp(home: LevelPathView()),
      ),
    );

    await tester.pump();

    await tester.pump(Duration.zero);

    expect(find.text('Ready to learn?'), findsOneWidget);
    expect(
      find.text('Python'),
      findsOneWidget,
    ); // Verifica se o override funcionou
    expect(find.byType(Button), findsAtLeastNWidgets(1));
  });
}
