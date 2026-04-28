import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

final totalXpProvider = FutureProvider<int>((ref) async {
  final supabase = Supabase.instance.client;
  final userId = supabase.auth.currentUser?.id;

  if (userId == null) {
    throw Exception('User not authenticated');
  }

  final response = await supabase
      .from('user_languages')
      .select('xp')
      .eq('user_id', userId);

  if (response.isEmpty) {
    return 0;
  }

  int totalXp = 0;
  for (final userLang in response) {
    totalXp += (userLang['xp'] ?? 0) as int;
  }

  return totalXp;
});
