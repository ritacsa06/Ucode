import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:ucode/services/user_cache_service.dart';
import 'package:ucode/model/user_model.dart';

void main() {
  late UserCacheService service;

  setUp(() {
    SharedPreferences.setMockInitialValues({});
    service = UserCacheService();
  });

  test('saveUserDate stores values and getUserData returns them', () async {
    final user = UserModel(
      id: '123',
      username: 'alice',
      avatar: '/path/to/avatar.png',
      email: 'alice@example.com',
      currentLanguageId: 'en',
    );

    await service.saveUserDate(user);

    final cached = await service.getUserData();

    expect(cached.id, '123');
    expect(cached.name, 'alice');
    expect(cached.email, 'alice@example.com');
    expect(cached.avatarPath, '/path/to/avatar.png');
    expect(cached.currentLanguageId, 'en');
    expect(cached.savedAt, isA<DateTime>());
  });

  test('clearUserData removes stored values', () async {
    final user = UserModel(
      id: '321',
      username: 'bob',
      avatar: '/tmp/bob.png',
      email: 'bob@example.com',
      currentLanguageId: 'pt',
    );

    await service.saveUserDate(user);
    await service.clearUserData();

    final cached = await service.getUserData();

    expect(cached.id, isNull);
    expect(cached.name, isNull);
    expect(cached.email, isNull);
    expect(cached.avatarPath, isNull);
    expect(cached.currentLanguageId, isNull);
    expect(cached.savedAt, isNull);
  });
}
