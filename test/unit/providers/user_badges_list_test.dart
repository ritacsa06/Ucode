import 'package:flutter_test/flutter_test.dart';
import 'package:ucode/model/badges_model.dart';

void main() {
  group('User badges list (unit)', () {
    test(
      'Given badge records, When parsed, Then user can see a list of badges',
      () {
        final records = [
          {
            'id': '1',
            'name': 'Python Beginner',
            'description': 'Complete level 1 in Python',
            'condition': 'python_beginner',
            'image_path': 'assets/badges/python_beginner.svg',
          },
          {
            'id': '2',
            'name': 'Python 50%',
            'description': 'Complete level 5 in Python',
            'condition': 'python_50',
            'image_path': 'assets/badges/python_50.svg',
          },
        ];

        final badges = records.map(BadgesModel.fromMap).toList();

        expect(badges, isNotEmpty);
        expect(badges.length, 2);
        expect(badges.first.name, 'Python Beginner');
        expect(badges.last.condition, 'python_50');
      },
    );

    test(
      'Given no badge records, When parsed, Then user sees an empty badges list',
      () {
        final records = <Map<String, dynamic>>[];
        final badges = records.map(BadgesModel.fromMap).toList();

        expect(badges, isEmpty);
      },
    );
  });
}
