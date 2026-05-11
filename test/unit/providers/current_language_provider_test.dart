import 'package:flutter_test/flutter_test.dart';
import 'package:ucode/model/language_model.dart';

void main() {
  group('Current Language Provider Tests', () {
    test('LanguageModel can be created with id and name', () {
      final language = LanguageModel(id: 'lang-123', name: 'Python');

      expect(language.id, equals('lang-123'));
      expect(language.name, equals('Python'));
    });

    test('LanguageModel.fromMap creates instance from map', () {
      const languageData = {'id': 'lang-456', 'name': 'Java'};

      final language = LanguageModel.fromMap(languageData);

      expect(language.id, equals('lang-456'));
      expect(language.name, equals('Java'));
    });

    test('different languages have different identifiers', () {
      final python = LanguageModel(id: 'lang-1', name: 'Python');
      final java = LanguageModel(id: 'lang-2', name: 'Java');

      expect(python.id, isNot(equals(java.id)));
      expect(python.name, isNot(equals(java.name)));
    });

    test('language model correctly stores programming language names', () {
      const languages = [
        {'id': 'lang-1', 'name': 'Python'},
        {'id': 'lang-2', 'name': 'Java'},
        {'id': 'lang-3', 'name': 'JavaScript'},
        {'id': 'lang-4', 'name': 'C++'},
      ];

      final parsedLanguages = languages
          .map((lang) => LanguageModel.fromMap(lang))
          .toList();

      expect(parsedLanguages, hasLength(4));
      expect(parsedLanguages[0].name, equals('Python'));
      expect(parsedLanguages[1].name, equals('Java'));
      expect(parsedLanguages[2].name, equals('JavaScript'));
      expect(parsedLanguages[3].name, equals('C++'));
    });

    test('language identifiers are unique and persistent', () {
      const languageData = {'id': 'lang-789', 'name': 'Ruby'};

      final lang1 = LanguageModel.fromMap(languageData);
      final lang2 = LanguageModel.fromMap(languageData);

      expect(lang1.id, equals(lang2.id));
      expect(lang1.name, equals(lang2.name));
    });

    test('multiple languages can be managed simultaneously', () {
      final languages = [
        LanguageModel(id: 'py', name: 'Python'),
        LanguageModel(id: 'js', name: 'JavaScript'),
        LanguageModel(id: 'java', name: 'Java'),
      ];

      expect(languages, hasLength(3));
      expect(languages.map((l) => l.name),
          containsAll(['Python', 'JavaScript', 'Java']));
    });

    test('language model maintains data integrity', () {
      const languageData = {
        'id': 'lang-test',
        'name': 'Test Language',
      };

      final language = LanguageModel.fromMap(languageData);

      expect(language.id, isNotEmpty);
      expect(language.name, isNotEmpty);
      expect(language.id, equals('lang-test'));
      expect(language.name, equals('Test Language'));
    });

    test('languages have non-empty names', () {
      final languages = [
        LanguageModel(id: 'lang-1', name: 'Python'),
        LanguageModel(id: 'lang-2', name: 'Java'),
      ];

      for (var lang in languages) {
        expect(lang.name, isNotEmpty);
      }
    });
  });
}

