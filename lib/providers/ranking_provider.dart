import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:ucode/model/user_languages_model.dart';

final rankingProvider = FutureProvider.family<List<UserLanguagesModel>, String>(
  (ref, languageId) async {
    final supabase = Supabase.instance.client;

    final data = await supabase
        .from('user_languages')
        .select()
        .eq('language_id', languageId)
        .order('xp', ascending: false)
        .limit(5);

    return data.map((map) => UserLanguagesModel.fromMap(map)).toList();
  },
);
