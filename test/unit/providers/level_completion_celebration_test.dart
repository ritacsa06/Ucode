import 'package:flutter_test/flutter_test.dart';

class LevelCompletionResult {
  final int earnedXp;
  final bool showCelebration;

  const LevelCompletionResult({
    required this.earnedXp,
    required this.showCelebration,
  });
}

LevelCompletionResult buildLevelCompletionResult({required int levelXp}) {
  return LevelCompletionResult(earnedXp: levelXp, showCelebration: true);
}

void main() {
  group('Level completion celebration (unit)', () {
    test(
      'Given a completed level, When result is created, Then user earns XP and celebration is shown',
      () {
        final result = buildLevelCompletionResult(levelXp: 50);

        expect(result.earnedXp, 50);
        expect(result.showCelebration, isTrue);
      },
    );
  });
}
