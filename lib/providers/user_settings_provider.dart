import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:ucode/providers/current_language_provider.dart';
import 'package:ucode/providers/user_data_provider.dart';
import 'package:ucode/services/user_cache_service.dart';

class UserSettingsNotifier extends Notifier<AsyncValue<void>> {
  @override
  AsyncValue<void> build() => const AsyncData(null);

  Future<void> updateInfo(
    String? username,
    String? bio,
    String? age,
    String? country,
  ) async {
    final trimmedUsername = username?.trim();
    if (trimmedUsername?.isEmpty == true) {
      throw Exception('Username cannot be empty');
    }

    state = const AsyncLoading();
    final supabase = Supabase.instance.client;

    try {
      final userId = supabase.auth.currentUser?.id;
      if (userId == null) {
        throw Exception('User not authenticated');
      }

      final Map<String, dynamic> updates = {};

      if (trimmedUsername != null) updates['username'] = trimmedUsername;
      if (bio != null) updates['bio'] = bio;
      if (country != null) updates['country'] = country;
      
      if (age != null && age.isNotEmpty) {
        updates['age'] = int.tryParse(age) ?? updates['age']; 
      }

      if (updates.isEmpty) {
        state = const AsyncData(null);
        return;
      }

      await supabase.from('users').update(updates).eq('id', userId);

      final userCache = UserCacheService();
      await userCache.clearUserData();

      ref.invalidate(userDataProvider);
      ref.invalidate(currentLanguageProvider);

      state = const AsyncData(null);
    } catch (error, stack) {
      state = AsyncError(error, stack);
      Error.throwWithStackTrace(error, stack);
    }
  }
}

final userSettingsProvider =
    NotifierProvider<UserSettingsNotifier, AsyncValue<void>>(
      UserSettingsNotifier.new,
    );
