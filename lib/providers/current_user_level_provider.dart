import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:ucode/providers/current_language_provider.dart';

final currentUserLevelProvider = FutureProvider<int>((ref) async {
  final supabase = Supabase.instance.client;

  final testerId = '232bb686-96bd-4b6f-bc12-ca6f3987be1b';

  final (langId, langName) = await ref.watch(currentLanguageProvider.future);

  final data = await supabase
      .from('user_levels')
      .select('completed, levels(order, language_id)')
      .eq('user_id', testerId)
      .eq('levels.language_id', langId)
      .order('order', referencedTable: 'levels', ascending: true)
      .limit(1);

  if (data.isEmpty) {
    return 1;
  }

  for (var row in data) {
    if (row['is_completed'] == false) {
      return row['levels']['order'] as int;
    }
  }

  return data!.last['levels']['order'] as int;
});
