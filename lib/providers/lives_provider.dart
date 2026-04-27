import 'package:flutter_riverpod/flutter_riverpod.dart';

class LivesNotifier extends Notifier<int> {
  static const int _initialLives = 3;

  @override
  int build() => _initialLives;

  bool loseLife() {
    if (state > 0) state = state - 1;

    return state > 0;
  }

  void resetLives() => state = _initialLives;
}

final livesProvider = NotifierProvider<LivesNotifier, int>(
  () => LivesNotifier(),
);
