import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:ucode/model/badges_model.dart';
import 'package:ucode/providers/user_badges_provider.dart';

class BadgeCheckService {
  final WidgetRef ref;
  final _supabase = Supabase.instance.client;

  BadgeCheckService(this.ref);

  Future<void> syncPastBadges() async {
    final userId = _supabase.auth.currentUser?.id;
    if (userId == null) return;

    try {
      final data = await _supabase
          .from('user_levels')
          .select('''
            completed, 
            levels!inner (
              level_order,
              languages!inner (
                name
              )
            )
          ''')
          .eq('user_id', userId)
          .order('level_order', referencedTable: 'levels', ascending: true);

      if ((data as List).isEmpty) return;

      final Map<String, int> maxLevelsByLanguage = {};

      for (var row in data as List) {
        final levelMap = row['levels'] as Map<String, dynamic>?;
        if (levelMap == null) continue;

        final languageMap = levelMap['languages'] as Map<String, dynamic>?;
        if (languageMap == null) continue;

        final String languageName = languageMap['name'];
        final int levelOrder = levelMap['level_order'] ?? 0;

        if (row['completed'] == true) {
          final currentMax = maxLevelsByLanguage[languageName] ?? 0;
          if (levelOrder > currentMax) {
            maxLevelsByLanguage[languageName] = levelOrder;
          }
        }
      }

      final userBadgesAsync = ref.read(userBadgesProvider(userId));
      final currentBadges = userBadgesAsync.value ?? [];
      final Set<String> existingConditions = currentBadges
          .map((b) => b.condition.toLowerCase())
          .toSet();

      List<String> conditionsToUnlock = [];

      maxLevelsByLanguage.forEach((languageName, maxLevel) {
        // Mapeamento correto para evitar o caractere '+' nos caminhos/condições
        final String langKey = languageName == 'C++'
            ? 'cpp'
            : languageName.toLowerCase();

        if (maxLevel >= 1) conditionsToUnlock.add('${langKey}_beginner');
        if (maxLevel >= 3) conditionsToUnlock.add('${langKey}_25');
        if (maxLevel >= 5) conditionsToUnlock.add('${langKey}_50');
        if (maxLevel >= 8) conditionsToUnlock.add('${langKey}_75');
        if (maxLevel >= 10) conditionsToUnlock.add('${langKey}_finalist');
      });

      final missingConditions = conditionsToUnlock
          .where((cond) => !existingConditions.contains(cond))
          .toList();
      if (missingConditions.isEmpty) return;

      // Nota: Corrigido de '.inFilter()' para '.in_()' que é o método oficial do SDK do Supabase em Flutter
      final badgesRows = await _supabase
          .from('badges')
          .select('id, condition')
          .inFilter('condition', missingConditions);
      if ((badgesRows as List).isEmpty) return;

      final List<Map<String, dynamic>> recordsToInsert = (badgesRows as List)
          .map((row) {
            return {'user_id': userId, 'badge_id': row['id']};
          })
          .toList();

      await _supabase
          .from('user_badges')
          .upsert(recordsToInsert, onConflict: 'user_id, badge_id');
      ref.invalidate(userBadgesProvider(userId));
    } catch (e) {
      debugPrint('Erro ao sincronizar medalhas: $e');
    }
  }

  // Mudamos de Future<void> para Future<BadgesModel?>
  Future<BadgesModel?> checkAndUnlockBadge({
    required String languageName,
    required int completedLevelOrder,
  }) async {
    final userId = _supabase.auth.currentUser?.id;
    if (userId == null) return null;

    try {
      String? conditionToUnlock;
      final String langKey = languageName == 'C++'
          ? 'cpp'
          : languageName.toLowerCase();

      if (completedLevelOrder == 1) conditionToUnlock = '${langKey}_beginner';
      if (completedLevelOrder == 3) conditionToUnlock = '${langKey}_25';
      if (completedLevelOrder == 5) conditionToUnlock = '${langKey}_50';
      if (completedLevelOrder == 8) conditionToUnlock = '${langKey}_75';
      if (completedLevelOrder == 10) conditionToUnlock = '${langKey}_finalist';

      if (conditionToUnlock == null) return null;

      final userBadgesAsync = ref.read(userBadgesProvider(userId));
      final currentBadges = userBadgesAsync.value ?? [];

      final alreadyHasIt = currentBadges.any(
        (b) => b.condition.toLowerCase() == conditionToUnlock,
      );
      if (alreadyHasIt) return null;

      // Buscamos o registo completo da medalha (id, name, description, image_path)
      final badgeData = await _supabase
          .from('badges')
          .select()
          .eq('condition', conditionToUnlock)
          .maybeSingle();

      if (badgeData == null) return null;

      // Criamos o objeto para retornar à View de Parabéns
      final newBadge = BadgesModel.fromMap(badgeData);

      await _supabase.from('user_badges').upsert({
        'user_id': userId,
        'badge_id': newBadge.id,
      }, onConflict: 'user_id, badge_id');

      ref.invalidate(userBadgesProvider(userId));

      return newBadge; // ✨ RETORNA A MEDALHA DESBLOQUEADA!
    } catch (e) {
      debugPrint('Erro ao verificar/desbloquear badge: $e');
      return null;
    }
  }
}
