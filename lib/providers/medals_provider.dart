import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ucode/model/badges_model.dart';
import 'package:ucode/model/profile_badges_model.dart';

class BadgesNotifier extends Notifier<List<ProfileBadge>> {
  @override
  List<ProfileBadge> build() {
    // Mudar isto dps com os dados certos
    return [
      ProfileBadge(
        badge: BadgesModel(
          id: 'first_level',
          name: 'Code Cadet',
          description: 'Complete your first coding level',
          condition: 'level_1_complete',
        ),
        earnedAt: null, 
      ),
    ];
  }

  void unlockBadge(String badgeId, DateTime earnedAt) {
    state = state.map((item) {
      if (item.badge.id == badgeId) {
        return ProfileBadge(badge: item.badge, earnedAt: earnedAt);
      }
      return item;
    }).toList();
  }
}

final badgesProvider = NotifierProvider<BadgesNotifier, List<ProfileBadge>>(() {
  return BadgesNotifier();
});