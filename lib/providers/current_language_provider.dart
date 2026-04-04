import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:ucode/model/language_model.dart';
import 'package:ucode/model/user_model.dart';

final currentLanguageProvider = FutureProvider<String>((ref) async {
  final supabase = Supabase.instance.client;

  final testerId = '232bb686-96bd-4b6f-bc12-ca6f3987be1b';

  final data = await supabase
      .from('users')
      .select('languages(name)')
      .eq('id', testerId)
      .single();

  final languageMap = data['languages'] as Map<String, dynamic>?;

  if (languageMap == null) return "Nenhuma língua";

  return languageMap['name'] as String;
});
