import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ucode/providers/current_language_provider.dart';
import 'package:ucode/providers/current_user_level_provider.dart';
import 'package:ucode/view/level_path/level_path_view.dart';
import 'package:ucode/view/level_path/widgets/button.dart';

void main() {
  setUp(() {
    final binding = TestWidgetsFlutterBinding.ensureInitialized();
    binding.window.physicalSizeTestValue = const Size(1080, 1920);
    binding.window.devicePixelRatioTestValue = 1.0;
  });

  // Limpa depois do teste
  tearDown(() {
    final binding = TestWidgetsFlutterBinding.ensureInitialized();
    binding.window.clearPhysicalSizeTestValue();
    binding.window.clearDevicePixelRatioTestValue();
  });

  testWidgets('LevelPathView must render list of levels and appBar', (
    WidgetTester tester,
  ) async {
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
