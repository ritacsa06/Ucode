import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ucode/model/badges_model.dart'; // Adjust this path to your BadgesModel

// 1. Defining the UI Wrapper class right here so it's always recognized as a type
class ProfileBadge {
  final BadgesModel badge;
  final DateTime? earnedAt;

  ProfileBadge({
    required this.badge,
    this.earnedAt,
  });

  bool get isUnlocked => earnedAt != null;
}

// 2. Your Notifier using the newly defined ProfileBadge type
class BadgesNotifier extends Notifier<List<ProfileBadge>> {
  @override
  List<ProfileBadge> build() {
    // This will be empty or populated by your database fetch later
    return [
      ProfileBadge(
        badge: BadgesModel(
          id: 'first_level',
          name: 'Code Cadet',
          description: 'Complete your first coding level',
          condition: 'level_1_complete',
        ),
        earnedAt: DateTime.now(), // Test item: marked as unlocked
      ),
      ProfileBadge(
        badge: BadgesModel(
          id: 'master_coder',
          name: 'Master Coder',
          description: 'Complete all tracks',
          condition: 'all_tracks_complete',
        ),
        earnedAt: null, // Test item: marked as locked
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

// 3. The global provider
final badgesProvider = NotifierProvider<BadgesNotifier, List<ProfileBadge>>(() {
  return BadgesNotifier();
});