import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:ucode/model/level_model.dart';

class UserProgressProvider extends Notifier<AsyncValue<void>> {
  @override
  AsyncValue<void> build() {
    return const AsyncData(null);
  }

  Future<void> updateLevel(LevelModel level) async {
    state = const AsyncLoading();

    final supabase = Supabase.instance.client;

    try {
      final userId = '232bb686-96bd-4b6f-bc12-ca6f3987be1b';

      await supabase.from('user_levels').upsert({
        'user_id': userId,
        'level_id': level.id,
        'completed': true,
      });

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
        });
      }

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
