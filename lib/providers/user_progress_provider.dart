import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:ucode/model/level_model.dart';
import 'package:ucode/providers/current_language_provider.dart';
import 'package:ucode/providers/current_user_level_provider.dart';

class UserProgressProvider extends Notifier<AsyncValue<void>> {
  @override
  AsyncValue<void> build() {
    return const AsyncData(null);
  }

  Future<void> updateLevel(LevelModel level) async {
    state = const AsyncLoading();

    final supabase = Supabase.instance.client;

    try {
      // final userId = '232bb686-96bd-4b6f-bc12-ca6f3987be1b';
      final testerIdcpp = '0f5ef646-55d4-4ef8-9946-6269a9d8d4a1';

      await supabase.from('user_levels').upsert({
        'user_id': testerIdcpp,
        'level_id': level.id,
        'completed': true,
      }, onConflict: 'user_id,level_id');

      final userLangData = await supabase
          .from('user_languages')
          .select('xp')
          .eq('user_id', testerIdcpp)
          .eq('language_id', level.languageId)
          .maybeSingle();

      if (userLangData != null) {
        int currentXp = (userLangData['xp'] ?? 0) as int;

        await supabase
            .from('user_languages')
            .update({'xp': currentXp + level.experience})
            .eq('user_id', testerIdcpp)
            .eq('language_id', level.languageId);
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
          'user_id': testerIdcpp,
          'level_id': nextLevelId,
          'completed': false,
        }, onConflict: 'user_id,level_id');
      }

      ref.invalidate(currentUserLevelProvider);
      ref.invalidate(currentLanguageProvider);

      state = AsyncData(null);
    } catch (error) {
      state = AsyncError('Error updating level', StackTrace.current);
    }
  }
}

final userProgressNotifierProvider =
    NotifierProvider<UserProgressProvider, AsyncValue<void>>(
      UserProgressProvider.new,
    );
