import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:ucode/model/user_model.dart';
import 'package:ucode/services/user_cache_service.dart';

final userCacheService = UserCacheService();

final userDataProvider = FutureProvider<UserModel>((ref) async {
  final cached = await userCacheService.getUserData();
  final isNotValid =
      cached.savedAt == null ||
      DateTime.now().difference(cached.savedAt!) > const Duration(hours: 24);

  if (cached.name != null && !isNotValid) {
    debugPrint('Using cached user data');

    return UserModel(
      id: cached.id!,
      username: cached.name!,
      email: cached.email!,
      avatar: cached.avatarPath!,
      currentLanguageId: cached.currentLanguageId!,
      bio: cached.bio,
      age: cached.age,
      country: cached.country,
    );
  } else {
    await userCacheService.clearUserData();

    final supabase = Supabase.instance.client;
    final user = supabase.auth.currentUser;

    if (user == null) {
      throw Exception('No user logged in');
    }

    final response = await supabase
        .from('users')
        .select()
        .eq('id', user.id)
        .single();

    final data = response;

    final userModel = UserModel.fromMap(data);
    await userCacheService.saveUserDate(userModel);

    return userModel;
  }
});
