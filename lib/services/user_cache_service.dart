import 'package:shared_preferences/shared_preferences.dart';
import 'package:ucode/model/user_model.dart';

class UserCacheService {
  static const _keyId = 'user_id';
  static const _keyName = 'user_name';
  static const _keyEmail = 'user_email';
  static const _keySavedAt = 'user_saved_at';
  static const _keyAvatarPath = 'user_avatar_path';
  static const _keyCurrentLanguageId = 'user_current_language_id';

  Future<void> saveUserDate(UserModel user) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_keyId, user.id);
    await prefs.setString(_keyName, user.username);
    await prefs.setString(_keyEmail, user.email);
    await prefs.setString(_keyAvatarPath, user.avatar);
    await prefs.setString(_keyCurrentLanguageId, user.currentLanguageId);
    await prefs.setInt(_keySavedAt, DateTime.now().millisecondsSinceEpoch);
  }

  Future<
    ({
      String? id,
      String? name,
      String? email,
      String? avatarPath,
      String? currentLanguageId,
      String? bio,
      int? age,
      String? country,
      DateTime? savedAt,
    })
  >
  getUserData() async {
    final prefs = await SharedPreferences.getInstance();
    final id = prefs.getString(_keyId);
    final name = prefs.getString(_keyName);
    final email = prefs.getString(_keyEmail);
    final avatarPath = prefs.getString(_keyAvatarPath);
    final currentLanguageId = prefs.getString(_keyCurrentLanguageId);
    final bio = prefs.getString('bio');
    final age = prefs.getInt('age');
    final country = prefs.getString('country');
    final savedAtMillis = prefs.getInt(_keySavedAt);

    DateTime? savedAt;
    if (savedAtMillis != null) {
      savedAt = DateTime.fromMillisecondsSinceEpoch(savedAtMillis);
    }

    return (
      id: id,
      name: name,
      email: email,
      avatarPath: avatarPath,
      currentLanguageId: currentLanguageId,
      bio: bio,
      age: age,
      country: country,
      savedAt: savedAt,
    );
  }

  Future<void> clearUserData() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_keyId);
    await prefs.remove(_keyName);
    await prefs.remove(_keyEmail);
    await prefs.remove(_keySavedAt);
    await prefs.remove(_keyAvatarPath);
    await prefs.remove('bio');
    await prefs.remove('age');
    await prefs.remove('country');
    await prefs.remove(_keyCurrentLanguageId);
  }
}
