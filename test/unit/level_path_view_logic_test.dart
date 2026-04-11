import 'package:flutter_test/flutter_test.dart';
import 'package:ucode/view/level_path/level_path_view.dart';

void main() {
  group('Level Path View Logic Unit Tests', () {
    test('Must return Python icon when Python is current language ', () {
      final icon = LevelPathView.getLanguageIcon('Python');
      expect(icon, 'assets/icon/python.png');
    });

    test('Must return C++ icon when Python is current language ', () {
      final icon = LevelPathView.getLanguageIcon('C++');
      expect(icon, 'assets/icon/cpp.png');
    });

    test('Must return HTML icon when Python is current language ', () {
      final icon = LevelPathView.getLanguageIcon('HTML');
      expect(icon, 'assets/icon/HTML.png');
    });
  });
}
