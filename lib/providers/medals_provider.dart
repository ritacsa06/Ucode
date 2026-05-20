import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter/foundation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:ucode/model/badges_model.dart';
import 'package:ucode/model/profile_badges_model.dart';

@visibleForTesting
bool isBadgeConditionMetForStats({
  required String conditionRaw,
  required int completedLevels,
  required int totalLevels,
  required int totalXp,
  required int startedLanguages,
  required Set<String> startedLanguageIds,
  required Set<String> completedLevelOrders,
  required Set<String> completedLevelOrdersByLanguage,
}) {
  final condition = conditionRaw.trim().toLowerCase();

  if (condition == 'all_tracks_complete' ||
      condition == 'completed_100_percent') {
    return totalLevels > 0 && completedLevels >= totalLevels;
  }

  final firstLevelPattern = RegExp(r'^level_(\d+)_complete$');
  final firstLevelMatch = firstLevelPattern.firstMatch(condition);
  if (firstLevelMatch != null) {
    final levelOrder = firstLevelMatch.group(1)!;
    return completedLevelOrders.contains(levelOrder);
  }

  final levelsPattern = RegExp(r'^complete_(\d+)_levels$');
  final levelsMatch = levelsPattern.firstMatch(condition);
  if (levelsMatch != null) {
    final requiredCompleted = int.parse(levelsMatch.group(1)!);
    return completedLevels >= requiredCompleted;
  }

  final xpPattern = RegExp(r'^(xp|total_xp)_(\d+)$');
  final xpMatch = xpPattern.firstMatch(condition);
  if (xpMatch != null) {
    final requiredXp = int.parse(xpMatch.group(2)!);
    return totalXp >= requiredXp;
  }

  if (condition == 'started_first_language') return startedLanguages >= 1;
  if (condition == 'started_2_languages') return startedLanguages >= 2;
  if (condition == 'started_3_languages') return startedLanguages >= 3;
  if (condition == 'reach_level_5_any_language') {
    return completedLevelOrders.contains('5');
  }

  final startedLanguagePattern = RegExp(r'^started_language_([a-z0-9-]+)$');
  final startedLanguageMatch = startedLanguagePattern.firstMatch(condition);
  if (startedLanguageMatch != null) {
    final languageId = startedLanguageMatch.group(1)!;
    return startedLanguageIds.contains(languageId);
  }

  final levelInLanguagePattern = RegExp(
    r'^reach_level_(\d+)_language_([a-z0-9-]+)$',
  );
  final levelInLanguageMatch = levelInLanguagePattern.firstMatch(condition);
  if (levelInLanguageMatch != null) {
    final levelOrder = levelInLanguageMatch.group(1)!;
    final languageId = levelInLanguageMatch.group(2)!;
    return completedLevelOrdersByLanguage.contains('$languageId:$levelOrder');
  }

  return false;
}

class BadgesNotifier extends AsyncNotifier<List<ProfileBadge>> {
  final SupabaseClient _supabase = Supabase.instance.client;

  @override
  Future<List<ProfileBadge>> build() async {
    return _fetchProfileBadges();
  }

  Future<void> checkAndUnlockBadges() async {
    final userId = _supabase.auth.currentUser?.id;
    if (userId == null) return;

    final currentBadges = state.value ?? await _fetchProfileBadges();
    final now = DateTime.now().toUtc();
    var anyUnlocked = false;

    for (final badge in currentBadges) {
      if (badge.isUnlocked) continue;

      final matched = await _isConditionMatched(userId, badge.badge.condition);
      if (!matched) continue;

      await _supabase.from('user_badges').upsert({
        'user_id': userId,
        'badge_id': badge.badge.id,
        'earned_at': now.toIso8601String(),
      }, onConflict: 'user_id,badge_id');

      anyUnlocked = true;
    }

    if (anyUnlocked) {
      state = AsyncData(await _fetchProfileBadges());
    }
  }

  Future<List<ProfileBadge>> _fetchProfileBadges() async {
    final userId = _supabase.auth.currentUser?.id;

    final badgesData = await _supabase.from('badges').select();
    final badges = badgesData.map(BadgesModel.fromMap).toList();

    if (userId == null) {
      return badges
          .map((badge) => ProfileBadge(badge: badge, earnedAt: null))
          .toList();
    }

    final userBadgesData = await _supabase
        .from('user_badges')
        .select('badge_id, earned_at')
        .eq('user_id', userId);

    final unlockedByBadgeId = <String, DateTime>{};
    for (final row in userBadgesData) {
      final badgeId = row['badge_id'] as String?;
      final earnedAtRaw = row['earned_at'] as String?;
      if (badgeId == null || earnedAtRaw == null) continue;
      unlockedByBadgeId[badgeId] = DateTime.parse(earnedAtRaw);
    }

    return badges.map((badge) {
      return ProfileBadge(badge: badge, earnedAt: unlockedByBadgeId[badge.id]);
    }).toList();
  }

  Future<bool> _isConditionMatched(String userId, String conditionRaw) async {
    final condition = conditionRaw.trim().toLowerCase();

    if (condition == 'all_tracks_complete') {
      final total = await _totalLevelsCount();
      if (total == 0) return false;
      final completed = await _completedLevelsCount(userId);
      return completed >= total;
    }

    final firstLevelPattern = RegExp(r'^level_(\d+)_complete$');
    final firstLevelMatch = firstLevelPattern.firstMatch(condition);
    if (firstLevelMatch != null) {
      final levelOrder = int.parse(firstLevelMatch.group(1)!);
      return _isLevelOrderCompleted(userId, levelOrder);
    }

    final levelsPattern = RegExp(r'^complete_(\d+)_levels$');
    final levelsMatch = levelsPattern.firstMatch(condition);
    if (levelsMatch != null) {
      final requiredCompleted = int.parse(levelsMatch.group(1)!);
      final completed = await _completedLevelsCount(userId);
      return completed >= requiredCompleted;
    }

    final xpPattern = RegExp(r'^(xp|total_xp)_(\d+)$');
    final xpMatch = xpPattern.firstMatch(condition);
    if (xpMatch != null) {
      final requiredXp = int.parse(xpMatch.group(2)!);
      final totalXp = await _totalXp(userId);
      return totalXp >= requiredXp;
    }

    if (condition == 'started_first_language') {
      final count = await _startedLanguagesCount(userId);
      return count >= 1;
    }

    if (condition == 'started_2_languages') {
      final count = await _startedLanguagesCount(userId);
      return count >= 2;
    }

    if (condition == 'started_3_languages') {
      final count = await _startedLanguagesCount(userId);
      return count >= 3;
    }

    if (condition == 'reach_level_5_any_language') {
      return _hasReachedLevelOrderInAnyLanguage(userId, 5);
    }

    if (condition == 'completed_100_percent') {
      final total = await _totalLevelsCount();
      if (total == 0) return false;
      final completed = await _completedLevelsCount(userId);
      return completed >= total;
    }

    final startedLanguagePattern = RegExp(r'^started_language_([a-z0-9-]+)$');
    final startedLanguageMatch = startedLanguagePattern.firstMatch(condition);
    if (startedLanguageMatch != null) {
      final languageId = startedLanguageMatch.group(1)!;
      return _hasStartedLanguage(userId, languageId);
    }

    final levelInLanguagePattern = RegExp(
      r'^reach_level_(\d+)_language_([a-z0-9-]+)$',
    );
    final levelInLanguageMatch = levelInLanguagePattern.firstMatch(condition);
    if (levelInLanguageMatch != null) {
      final levelOrder = int.parse(levelInLanguageMatch.group(1)!);
      final languageId = levelInLanguageMatch.group(2)!;
      return _hasReachedLevelOrderInLanguage(userId, languageId, levelOrder);
    }

    return false;
  }

  Future<bool> _isLevelOrderCompleted(String userId, int levelOrder) async {
    final data = await _supabase
        .from('user_levels')
        .select('id, levels!inner(level_order)')
        .eq('user_id', userId)
        .eq('completed', true)
        .eq('levels.level_order', levelOrder)
        .limit(1);
    return data.isNotEmpty;
  }

  Future<int> _completedLevelsCount(String userId) async {
    final data = await _supabase
        .from('user_levels')
        .select('id')
        .eq('user_id', userId)
        .eq('completed', true);
    return data.length;
  }

  Future<int> _totalLevelsCount() async {
    final data = await _supabase.from('levels').select('id');
    return data.length;
  }

  Future<int> _totalXp(String userId) async {
    final data = await _supabase
        .from('user_languages')
        .select('xp')
        .eq('user_id', userId);

    var total = 0;
    for (final row in data) {
      total += (row['xp'] ?? 0) as int;
    }
    return total;
  }

  Future<int> _startedLanguagesCount(String userId) async {
    final data = await _supabase
        .from('user_levels')
        .select('levels!inner(language_id)')
        .eq('user_id', userId);

    final languageIds = <String>{};
    for (final row in data) {
      final level = row['levels'] as Map<String, dynamic>?;
      final languageId = level?['language_id'] as String?;
      if (languageId != null) {
        languageIds.add(languageId.toLowerCase());
      }
    }
    return languageIds.length;
  }

  Future<bool> _hasStartedLanguage(String userId, String languageId) async {
    final data = await _supabase
        .from('user_levels')
        .select('id, levels!inner(language_id)')
        .eq('user_id', userId)
        .eq('levels.language_id', languageId)
        .limit(1);
    return data.isNotEmpty;
  }

  Future<bool> _hasReachedLevelOrderInAnyLanguage(
    String userId,
    int levelOrder,
  ) async {
    final data = await _supabase
        .from('user_levels')
        .select('id, levels!inner(level_order)')
        .eq('user_id', userId)
        .eq('completed', true)
        .eq('levels.level_order', levelOrder)
        .limit(1);
    return data.isNotEmpty;
  }

  Future<bool> _hasReachedLevelOrderInLanguage(
    String userId,
    String languageId,
    int levelOrder,
  ) async {
    final data = await _supabase
        .from('user_levels')
        .select('id, levels!inner(level_order, language_id)')
        .eq('user_id', userId)
        .eq('completed', true)
        .eq('levels.language_id', languageId)
        .eq('levels.level_order', levelOrder)
        .limit(1);
    return data.isNotEmpty;
  }

  void markUnlockedLocally(String badgeId, DateTime earnedAt) {
    final badges = state.value;
    if (badges == null) return;

    state = AsyncData(
      badges.map((item) {
        if (item.badge.id == badgeId) {
          return ProfileBadge(badge: item.badge, earnedAt: earnedAt);
        }
        return item;
      }).toList(),
    );
  }
}

final badgesProvider =
    AsyncNotifierProvider<BadgesNotifier, List<ProfileBadge>>(() {
      return BadgesNotifier();
    });
