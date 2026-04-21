import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ucode/view/level_path/widgets/button.dart';

void main() {
  group('Button Logic Unit Tests', () {
    test('Must return green for the current level', () {
      var button = Button(
        level: 1,
        isCompleted: false,
        isCurrentLevel: true,
        onPressed: () {},
      );
      expect(button.getTextColor(), Color.fromRGBO(28, 69, 56, 1.0));
    });

    test('Must return grey for locked level', () {
      var button = Button(
        level: 5,
        isCompleted: false,
        isCurrentLevel: false,
        onPressed: () {},
      );
      expect(button.getTextColor(), Colors.grey[800]);
    });

    test('Must return yellow for completed level', () {
      var button = Button(
        level: 5,
        isCompleted: true,
        isCurrentLevel: false,
        onPressed: () {},
      );
      expect(button.getTextColor(), Color.fromRGBO(176, 105, 6, 1.0));
    });
  });
}
