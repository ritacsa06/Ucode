import 'package:flutter_test/flutter_test.dart';
import 'package:ucode/providers/medals_provider.dart';

void main() {
  group('Badge unlock acceptance (unit)', () {
    test(
      'Given authenticated user context, When condition is completed, Then badge condition is matched (100% progress)',
      () {
        final matched = isBadgeConditionMetForStats(
          conditionRaw: 'completed_100_percent',
          completedLevels: 10,
          totalLevels: 10,
          totalXp: 1200,
          startedLanguages: 2,
          startedLanguageIds: {'c56f96a0-1085-46ad-ac21-88754b0d0bf6'},
          completedLevelOrders: {
            '1',
            '2',
            '3',
            '4',
            '5',
            '6',
            '7',
            '8',
            '9',
            '10',
          },
          completedLevelOrdersByLanguage: {
            'c56f96a0-1085-46ad-ac21-88754b0d0bf6:1',
            'c56f96a0-1085-46ad-ac21-88754b0d0bf6:5',
          },
        );

        expect(matched, isTrue);
      },
    );

    test(
      'Given authenticated user context, When condition is not completed, Then badge condition is not matched',
      () {
        final matched = isBadgeConditionMetForStats(
          conditionRaw: 'complete_10_levels',
          completedLevels: 4,
          totalLevels: 10,
          totalXp: 300,
          startedLanguages: 1,
          startedLanguageIds: {'c56f96a0-1085-46ad-ac21-88754b0d0bf6'},
          completedLevelOrders: {'1', '2', '3', '4'},
          completedLevelOrdersByLanguage: {
            'c56f96a0-1085-46ad-ac21-88754b0d0bf6:1',
          },
        );

        expect(matched, isFalse);
      },
    );
  });
}
