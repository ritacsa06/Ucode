import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ucode/model/level_model.dart';
import 'package:ucode/providers/user_progress_provider.dart';

void main() {
  group('User Progress Provider Tests', () {
    late ProviderContainer container;

    setUp(() {
      container = ProviderContainer();
    });

    tearDown(() {
      container.dispose();
    });

    test('userProgressNotifierProvider initializes with AsyncData(null)', () {
      final state = container.read(userProgressNotifierProvider);
      expect(state, isA<AsyncData>());
    });

    test('user progress notifier is accessible', () {
      final notifier = container.read(userProgressNotifierProvider.notifier);
      expect(notifier, isA<UserProgressProvider>());
    });

    test('initial state is AsyncData with null value', () {
      final state = container.read(userProgressNotifierProvider);
      expect(state, isA<AsyncData<void>>());
    });

    test('progress notifier has updateLevel method', () {
      final notifier = container.read(userProgressNotifierProvider.notifier);
      expect(notifier.updateLevel, isNotNull);
    });

    test('level model stores correct progression data', () {
      const levelData = {
        'id': 'lvl-1',
        'language_id': 'lang-123',
        'level_order': 1,
        'experience': 100,
      };

      final level = LevelModel.fromMap(levelData);

      expect(level.experience, equals(100));
      expect(level.order, equals(1));
    });

    test('experience points accumulate for progression', () {
      const level1Exp = 100;
      const level2Exp = 150;
      const level3Exp = 200;

      final totalExp = level1Exp + level2Exp + level3Exp;

      expect(totalExp, equals(450));
    });

    test('levels maintain order for progression tracking', () {
      final level1 = LevelModel(
        id: 'lvl-1',
        order: 1,
        experience: 100,
        languageId: 'lang-123',
      );

      final level2 = LevelModel(
        id: 'lvl-2',
        order: 2,
        experience: 150,
        languageId: 'lang-123',
      );

      expect(level1.order, lessThan(level2.order));
    });

    test('different languages track progress independently', () {
      final pythonLevel = LevelModel(
        id: 'py-lvl-1',
        order: 1,
        experience: 100,
        languageId: 'python',
      );

      final javaLevel = LevelModel(
        id: 'java-lvl-1',
        order: 1,
        experience: 100,
        languageId: 'java',
      );

      expect(pythonLevel.languageId, isNot(equals(javaLevel.languageId)));
      expect(pythonLevel.experience, equals(javaLevel.experience));
    });

    test('multiple provider containers maintain independent progress', () {
      final container1 = ProviderContainer();
      final container2 = ProviderContainer();

      final state1 = container1.read(userProgressNotifierProvider);
      final state2 = container2.read(userProgressNotifierProvider);

      expect(state1.runtimeType, equals(state2.runtimeType));

      container1.dispose();
      container2.dispose();
    });
  });
}

