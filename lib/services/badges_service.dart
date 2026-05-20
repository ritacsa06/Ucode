import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:ucode/model/badges_model.dart';
import 'package:ucode/model/user_badges_model.dart';

class BadgesService {
  final _supabase = Supabase.instance.client;

  Future<List<BadgesModel>> getAllBadges() async {
    final response = await _supabase.from('badges').select();
    return (response as List).map((e) => BadgesModel.fromMap(e)).toList();
  }

  Future<List<UserBadgesModel>> getUserBadges(String userId) async {
    final response = await _supabase
        .from('user_badges')
        .select()
        .eq('user_id', userId);
    return (response as List).map((e) => UserBadgesModel.fromMap(e)).toList();
  }
}
