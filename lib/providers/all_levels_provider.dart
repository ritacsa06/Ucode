import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:ucode/model/level_model.dart';

final allLevelsProvider = FutureProvider.family<List<LevelModel>, String>((
  ref,
  languageId,
) async {
  final supabase = Supabase.instance.client;

  final data = await supabase
      .from('levels')
      .select()
      .eq('language_id', languageId)
      .order('level_order', ascending: true);

  return data.map((map) => LevelModel.fromMap(map)).toList();
});
