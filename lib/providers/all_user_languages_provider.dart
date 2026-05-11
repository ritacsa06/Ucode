import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

final allUserLanguagesProvider = FutureProvider<List<String>>((ref) async {
  final supabase = Supabase.instance.client;
  final user = supabase.auth.currentUser;
  if (user == null) {
    throw Exception('No user logged in');
  }

  final response = await supabase
      .from('user_languages')
      .select('languages(name)')
      .eq('user_id', user.id);

  return response.map((e) => e['languages']['name'] as String).toList();
});
