import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ucode/view/level_path/widgets/button.dart';

void main() {
  group('Button Logic Unit Tests', () {
    test('Must return green for the current level', () {
      const button = Button(level: 1, isCompleted: false, isCurrentLevel: true, onPressed: () {  },);
      expect(button.getTextColor(), Colors.green);
    });

    test('Must return grey for locked level', () {
      const button = Button(
        level: 5,
        isCompleted: false,
        isCurrentLevel: false,
      );
      expect(button.getTextColor(), Colors.grey[800]);
    });

    test('Must return yellow for completed level', () {
      const button = Button(level: 5, isCompleted: true, isCurrentLevel: false);
      expect(button.getTextColor(), Colors.amber);
    });
  });
}
