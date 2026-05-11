import 'package:flutter_test/flutter_test.dart';
import 'package:ucode/model/level_model.dart';

void main() {
  group('Current User Level Provider Tests', () {
    test('LevelModel can be created with required fields', () {
      final level = LevelModel(
        id: 'lvl-1',
        order: 1,
        experience: 10,
        languageId: 'lang-123',
      );

      expect(level.id, equals('lvl-1'));
      expect(level.order, equals(1));
      expect(level.experience, equals(10));
      expect(level.languageId, equals('lang-123'));
    });

    test('LevelModel.fromMap creates instance from map', () {
      const levelData = {
        'id': 'lvl-1',
        'language_id': 'lang-123',
        'level_order': 1,
        'experience': 10,
      };

      final level = LevelModel.fromMap(levelData);

      expect(level.order, equals(1));
      expect(level.id, equals('lvl-1'));
      expect(level.experience, equals(10));
    });

    test('multiple levels with same language can be compared', () {
      final level1 = LevelModel(
        id: 'lvl-1',
        order: 1,
        experience: 10,
        languageId: 'lang-123',
      );

      final level2 = LevelModel(
        id: 'lvl-2',
        order: 2,
        experience: 20,
        languageId: 'lang-123',
      );

      expect(level1.languageId, equals(level2.languageId));
      expect(level1.order, lessThan(level2.order));
    });

    test('level experience values are correctly stored', () {
      const levels = [10, 20, 30, 50, 100];

      for (int i = 0; i < levels.length; i++) {
        final level = LevelModel(
          id: 'lvl-${i + 1}',
          order: i + 1,
          experience: levels[i],
          languageId: 'lang-123',
        );

        expect(level.experience, equals(levels[i]));
      }
    });

    test('level identifiers are unique', () {
      final level1 = LevelModel(
        id: 'unique-1',
        order: 1,
        experience: 10,
        languageId: 'lang-123',
      );

      final level2 = LevelModel(
        id: 'unique-2',
        order: 2,
        experience: 20,
        languageId: 'lang-123',
      );

      expect(level1.id, isNot(equals(level2.id)));
    });

    test('levels support different programming languages', () {
      final pythonLevel = LevelModel(
        id: 'py-lvl-1',
        order: 1,
        experience: 10,
        languageId: 'python',
      );

      final javaLevel = LevelModel(
        id: 'java-lvl-1',
        order: 1,
        experience: 10,
        languageId: 'java',
      );

      expect(pythonLevel.languageId, isNot(equals(javaLevel.languageId)));
      expect(pythonLevel.order, equals(javaLevel.order));
    });
  });
}

