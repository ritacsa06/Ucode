import 'package:flutter_test/flutter_test.dart';
import 'package:ucode/view/select_avatar/select_avatar_view.dart';

void main() {
  group('Avatar Selection View Tests', () {
    test(
      'avatarMap should contain all 8 avatar paths',
      () {
        expect(avatarMap.length, 8);
        expect(avatarMap['assets/icon/bear.svg'], 0);
        expect(avatarMap['assets/icon/deer.svg'], 1);
        expect(avatarMap['assets/icon/panda.svg'], 2);
        expect(avatarMap['assets/icon/parrot.svg'], 3);
        expect(avatarMap['assets/icon/serpent.svg'], 4);
        expect(avatarMap['assets/icon/jaguar.svg'], 5);
        expect(avatarMap['assets/icon/bird.svg'], 6);
        expect(avatarMap['assets/icon/turtle.svg'], 7);
      },
    );

    test(
      'avatarMap should map unique paths to unique indices',
      () {
        final paths = avatarMap.keys.toList();
        final indices = avatarMap.values.toList();

        expect(paths.length, equals(indices.length));
        expect(indices.toSet().length, equals(8));
      },
    );

    test(
      'avatarMap keys should be valid asset paths',
      () {
        for (final path in avatarMap.keys) {
          expect(path.startsWith('assets/icon/'), true);
          expect(path.endsWith('.svg'), true);
        }
      },
    );

    test(
      'avatarMap values should be sequential integers starting from 0',
      () {
        final indices = avatarMap.values.toList()..sort();
        
        for (int i = 0; i < indices.length; i++) {
          expect(indices[i], i);
        }
      },
    );

    test(
      'avatarMap should have correct bear avatar path',
      () {
        expect(avatarMap['assets/icon/bear.svg'], 0);
      },
    );

    test(
      'avatarMap should have correct deer avatar path',
      () {
        expect(avatarMap['assets/icon/deer.svg'], 1);
      },
    );

    test(
      'avatarMap should have correct panda avatar path',
      () {
        expect(avatarMap['assets/icon/panda.svg'], 2);
      },
    );

    test(
      'avatarMap should have correct parrot avatar path',
      () {
        expect(avatarMap['assets/icon/parrot.svg'], 3);
      },
    );

    test(
      'avatarMap should have correct serpent avatar path',
      () {
        expect(avatarMap['assets/icon/serpent.svg'], 4);
      },
    );

    test(
      'avatarMap should have correct jaguar avatar path',
      () {
        expect(avatarMap['assets/icon/jaguar.svg'], 5);
      },
    );

    test(
      'avatarMap should have correct bird avatar path',
      () {
        expect(avatarMap['assets/icon/bird.svg'], 6);
      },
    );

    test(
      'avatarMap should have correct turtle avatar path',
      () {
        expect(avatarMap['assets/icon/turtle.svg'], 7);
      },
    );

    test(
      'avatarMap should not contain duplicate indices',
      () {
        final indices = avatarMap.values.toList();
        final uniqueIndices = indices.toSet();

        expect(indices.length, equals(uniqueIndices.length));
      },
    );

    test(
      'avatarMap index lookup should work correctly',
      () {
        // Test reverse lookup
        expect(avatarMap.entries.firstWhere((e) => e.value == 0).key, 'assets/icon/bear.svg');
        expect(avatarMap.entries.firstWhere((e) => e.value == 1).key, 'assets/icon/deer.svg');
        expect(avatarMap.entries.firstWhere((e) => e.value == 7).key, 'assets/icon/turtle.svg');
      },
    );
  });
}
