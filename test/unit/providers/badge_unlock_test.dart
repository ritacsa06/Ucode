import 'package:flutter_test/flutter_test.dart';

String? conditionForCompletedLevel({
  required String languageName,
  required int completedLevelOrder,
}) {
  final String langKey = languageName == 'C++'
      ? 'cpp'
      : languageName.toLowerCase();

  if (completedLevelOrder == 1) return '${langKey}_beginner';
  if (completedLevelOrder == 3) return '${langKey}_25';
  if (completedLevelOrder == 5) return '${langKey}_50';
  if (completedLevelOrder == 8) return '${langKey}_75';
  if (completedLevelOrder == 10) return '${langKey}_finalist';
  return null;
}

void main() {
  group('Badge unlock acceptance (unit)', () {
    test(
      'Given a milestone level, When completedLevelOrder is reached, Then the expected language condition is generated',
      () {
        final condition = conditionForCompletedLevel(
          languageName: 'Python',
          completedLevelOrder: 5,
        );

        expect(condition, 'python_50');
      },
    );

    test(
      'Given a non-milestone level, When completedLevelOrder does not match a threshold, Then no condition is generated',
      () {
        final condition = conditionForCompletedLevel(
          languageName: 'Python',
          completedLevelOrder: 4,
        );

        expect(condition, isNull);
      },
    );

    test(
      'Given C++ language name, When building condition keys, Then language is normalized to cpp',
      () {
        final condition = conditionForCompletedLevel(
          languageName: 'C++',
          completedLevelOrder: 10,
        );

        expect(condition, 'cpp_finalist');
      },
    );
  });
}
