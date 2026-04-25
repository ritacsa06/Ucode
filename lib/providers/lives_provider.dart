import 'package:flutter_riverpod/flutter_riverpod.dart';

class LivesNotifier extends Notifier<int> {
  static const int _initialLives = 3;

  @override
  int build() => _initialLives;

  void loseLife() {
    if (state > 0) state--;

    if (state == 0) {
      resetLives();
    }
  }

  void resetLives() => state = _initialLives;
}

final livesProvider = NotifierProvider<LivesNotifier, int>(
  () => LivesNotifier(),
);
