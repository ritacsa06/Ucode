import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:ucode/model/language_model.dart';

final currentLanguageProvider = FutureProvider<LanguageModel>((ref) async {
  final supabase = Supabase.instance.client;

  //final testerId = '232bb686-96bd-4b6f-bc12-ca6f3987be1b';
  final testerIdcpp = '0f5ef646-55d4-4ef8-9946-6269a9d8d4a1';

  final data = await supabase
      .from('users')
      .select('''
        languages!current_language_id (
          id,
          name
        )
      ''')
      .eq('id', testerIdcpp)
      .single();

  final languageMap = data['languages'] as Map<String, dynamic>?;

  if (languageMap == null) {
    throw Exception('Utilizador não tem uma linguagem selecionada');
  }

  return LanguageModel.fromMap(languageMap);
});
