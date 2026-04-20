import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:ucode/model/language_model.dart';
import 'package:ucode/model/level_model.dart';
import 'package:ucode/providers/current_language_provider.dart';

final currentUserLevelProvider = FutureProvider<LevelModel>((ref) async {
  final supabase = Supabase.instance.client;
  final userId = supabase.auth.currentUser?.id;

      if (userId == null) {
        throw Exception('Utilizador não autenticado no Supabase');
      }

  final LanguageModel language = await ref.watch(
    currentLanguageProvider.future,
  );

  final data = await supabase
      .from('user_levels')
      .select('''
      completed, 
      levels!inner (
        id,
        language_id,
        level_order,
        experience
      )
    ''')
      .eq('user_id', userId)
      .eq('levels.language_id', language.id)
      .order('level_order', referencedTable: 'levels', ascending: true);

  if (data.isEmpty) {
    final firstLevel = await supabase
        .from('levels')
        .select()
        .eq('language_id', language.id)
        .eq('level_order', 1)
        .single();

    return LevelModel.fromMap(firstLevel);
  }

  for (var row in data) {
    if (row['completed'] == false) {
      return LevelModel.fromMap(row['levels']);
    }
  }

  return LevelModel.fromMap(data.last['levels']);
});
