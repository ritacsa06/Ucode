import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:ucode/model/leaderboard_entry_model.dart';

final leaderboardProvider =
    FutureProvider.family<List<LeaderboardEntry>, String>((
      ref,
      languageId,
    ) async {
      final supabase = Supabase.instance.client;

      final data = await supabase
          .from('user_languages')
          .select('xp, users(username, avatar)')
          .eq('language_id', languageId)
          .order('xp', ascending: false)
          .limit(10);

      final entries = (data as List)
          .map((e) => LeaderboardEntry.fromMap(e as Map<String, dynamic>))
          .toList();

      entries.sort((a, b) {
        final xpCmp = b.xp.compareTo(a.xp);
        if (xpCmp != 0) return xpCmp;
        return a.username.compareTo(b.username);
      });

      return entries.take(5).toList();
    });
