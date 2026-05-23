import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:ucode/model/level_model.dart';
import 'package:ucode/providers/all_user_languages_provider.dart';
import 'package:ucode/providers/current_language_provider.dart';
import 'package:ucode/providers/current_user_level_provider.dart';
import 'package:ucode/providers/leaderboar_provider.dart';
import 'package:ucode/providers/total_xp_provider.dart';
import 'package:ucode/providers/completed_progress_provider.dart';
import 'package:ucode/providers/medals_provider.dart';

class UserProgressProvider extends Notifier<AsyncValue<void>> {
  @override
  AsyncValue<void> build() {
    return const AsyncData(null);
  }

  Future<void> updateLevel(LevelModel level) async {
    state = const AsyncLoading();

    final supabase = Supabase.instance.client;

    try {
      final userId = supabase.auth.currentUser?.id;

      if (userId == null) {
        throw Exception('User not authenticated');
      }

      await supabase.from('user_levels').upsert({
        'user_id': userId,
        'level_id': level.id,
        'completed': true,
      }, onConflict: 'user_id,level_id');

      final userLangData = await supabase
          .from('user_languages')
          .select('xp')
          .eq('user_id', userId)
          .eq('language_id', level.languageId)
          .maybeSingle();

      if (userLangData != null) {
        int currentXp = (userLangData['xp'] ?? 0) as int;

        await supabase
            .from('user_languages')
            .update({'xp': currentXp + level.experience})
            .eq('user_id', userId)
            .eq('language_id', level.languageId);
      } else {
        await supabase.from('user_languages').insert({
          'user_id': userId,
          'language_id': level.languageId,
          'xp': level.experience,
        });
      }

      final nextLevelResponse = await supabase
          .from('levels')
          .select('id')
          .eq('level_order', level.order + 1)
          .eq('language_id', level.languageId)
          .maybeSingle();

      if (nextLevelResponse != null) {
        final nextLevelId = nextLevelResponse['id'];

        await supabase.from('user_levels').upsert({
          'user_id': userId,
          'level_id': nextLevelId,
          'completed': false,
        }, onConflict: 'user_id,level_id');
      }

      ref.invalidate(currentUserLevelProvider);
      ref.invalidate(currentLanguageProvider);
      ref.invalidate(totalXpProvider);
      ref.invalidate(completedProgressProvider);
      ref.invalidate(allUserLanguagesProvider);
      ref.invalidate(leaderboardProvider);
      await ref.read(badgesProvider.notifier).checkAndUnlockBadges();
      
      state = AsyncData(null);
    } catch (error, stack) {
      state = AsyncError(error, stack);
    }
  }
}

final userProgressNotifierProvider =
    NotifierProvider<UserProgressProvider, AsyncValue<void>>(
      UserProgressProvider.new,
    );
