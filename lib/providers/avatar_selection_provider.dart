import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:ucode/providers/leaderboar_provider.dart';
import 'package:ucode/providers/user_data_provider.dart';
import 'package:ucode/services/user_cache_service.dart';

final userCache = UserCacheService();

class AvatarSelectionNotifier extends Notifier<AsyncValue<void>> {
  @override
  AsyncValue<void> build() => const AsyncData(null);

  Future<void> selectAvatar(String avatarPath) async {
    state = const AsyncLoading();
    final supabase = Supabase.instance.client;

    try {
      final userId = supabase.auth.currentUser?.id;

      if (userId == null) {
        throw Exception('Utilizador não autenticado no Supabase');
      }

      await supabase
          .from('users')
          .update({'avatar': avatarPath})
          .eq('id', userId);

      await userCache.clearUserData();

      state = const AsyncData(null);

      ref.invalidate(userDataProvider);
      ref.invalidate(leaderboardProvider);
    } catch (e, stack) {
      state = AsyncError(e, stack);
      Error.throwWithStackTrace(e, stack);
    }
  }
}

final avatarSelectionProvider =
    NotifierProvider<AvatarSelectionNotifier, AsyncValue<void>>(
      AvatarSelectionNotifier.new,
    );
