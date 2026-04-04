import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

final currentLanguageProvider = FutureProvider<(String id, String name)>((
  ref,
) async {
  final supabase = Supabase.instance.client;

  final testerId = '232bb686-96bd-4b6f-bc12-ca6f3987be1b';

  final data = await supabase
      .from('users')
      .select('languages(id, name)')
      .eq('id', testerId)
      .single();

  final languageMap = data?['languages'] as Map<String, dynamic>?;

  if (languageMap == null) return ('-1', "Nenhuma língua");

  return (languageMap['id'].toString(), languageMap['name'].toString());
});
