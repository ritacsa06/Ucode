import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:ucode/providers/current_language_provider.dart';
import 'package:ucode/providers/user_data_provider.dart';
import 'package:ucode/services/user_cache_service.dart';

class UserSettingsNotifier extends Notifier<AsyncValue<void>> {
  @override
  AsyncValue<void> build() => const AsyncData(null);

  Future<void> updateUsername(String username) async {
    final trimmedUsername = username.trim();
    if (trimmedUsername.isEmpty) {
      throw Exception('Username cannot be empty');
    }

    state = const AsyncLoading();
    final supabase = Supabase.instance.client;

    try {
      final userId = supabase.auth.currentUser?.id;
      if (userId == null) {
        throw Exception('User not authenticated');
      }

      await supabase
          .from('users')
          .update({'username': trimmedUsername})
          .eq('id', userId);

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

