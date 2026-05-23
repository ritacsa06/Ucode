import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:ucode/model/badges_model.dart';

final userBadgesProvider = FutureProvider.family<List<BadgesModel>, String>((
  ref,
  userId,
) async {
  final supabase = Supabase.instance.client;

  final data = await supabase
      .from('user_badges')
      .select('badges(id, name, description, condition, image_path)')
      .eq('user_id', userId);

  return (data as List)
      .map((e) => BadgesModel.fromMap(e['badges'] as Map<String, dynamic>))
      .toList();
});
