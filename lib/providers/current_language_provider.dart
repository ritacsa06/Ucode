import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:ucode/model/language_model.dart';

final currentLanguageProvider = FutureProvider<LanguageModel>((ref) async {
  final supabase = Supabase.instance.client;

  final userId = supabase.auth.currentUser?.id;

      if (userId == null) {
        throw Exception('Utilizador não autenticado no Supabase');
      }

  final data = await supabase
      .from('users')
      .select('''
        languages!current_language_id (
          id,
          name
        )
      ''')
      .eq('id', userId)
      .single();

  final languageMap = data['languages'] as Map<String, dynamic>?;

  if (languageMap == null) {
    throw Exception('Utilizador não tem uma linguagem selecionada');
  }

  return LanguageModel.fromMap(languageMap);
});
