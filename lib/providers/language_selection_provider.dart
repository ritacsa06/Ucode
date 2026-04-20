import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class LanguageSelectionNotifier extends Notifier<AsyncValue<void>> {
  @override
  AsyncValue<void> build() => const AsyncData(null);

  Future<void> selectInitialLanguage(String langId) async {
    state = const AsyncLoading();
    final supabase = Supabase.instance.client;

    try {
      final userId = '232bb686-96bd-4b6f-bc12-ca6f3987be1b';
        final testerIdcpp = '0f5ef646-55d4-4ef8-9946-6269a9d8d4a1';


      await supabase
          .from('users')
          .update({'current_language_id': langId})
          .eq('id', userId);

      final existingProgress = await supabase
          .from('user_levels')
          .select('id, levels!inner(language_id)')
          .eq('user_id', testerIdcpp)
          .eq('levels.language_id', langId)
          .limit(1)
          .maybeSingle();

      if (existingProgress == null) {
        final firstLevel = await supabase
            .from('levels')
            .select('id')
            .eq('language_id', langId)
            .eq('level_order', 1)
            .single();

        await supabase.from('user_levels').insert({
          'user_id': testerIdcpp,
          'level_id': firstLevel['id'],
          'completed': false,
        });
      }

      state = const AsyncData(null);
    } catch (e, stack) {
      state = AsyncError('Erro ao trocar de língua', stack);
    }
  }
}

final languageSelectionProvider =
    NotifierProvider<LanguageSelectionNotifier, AsyncValue<void>>(
      LanguageSelectionNotifier.new,
    );
