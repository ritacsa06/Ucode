import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:ucode/providers/current_language_provider.dart';
import 'package:ucode/providers/current_user_level_provider.dart';

class LanguageSelectionNotifier extends Notifier<AsyncValue<void>> {
  @override
  AsyncValue<void> build() => const AsyncData(null);

  Future<void> selectInitialLanguage(String langId) async {
    state = const AsyncLoading();
    final supabase = Supabase.instance.client;

    try {
      final userId = supabase.auth.currentUser?.id;

      if (userId == null) {
        throw Exception('Utilizador não autenticado no Supabase');
      }

      await supabase
          .from('users')
          .update({'current_language_id': langId})
          .eq('id', userId);

      final existingProgress = await supabase
          .from('user_levels')
          .select('id, levels!inner(language_id)')
          .eq('user_id', userId)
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
          'user_id': userId,
          'level_id': firstLevel['id'],
          'completed': false,
        });
      }

      state = const AsyncData(null);
    } catch (e, stack) {
      state = AsyncError(e, stack);
    }
  }
}

final languageSelectionProvider =
    NotifierProvider<LanguageSelectionNotifier, AsyncValue<void>>(
      LanguageSelectionNotifier.new,
    );
