import 'package:ucode/model/badges_model.dart';

class ProfileBadge {
  final BadgesModel badge;
  final DateTime? earnedAt;

  ProfileBadge({required this.badge, this.earnedAt});

  bool get isUnlocked => earnedAt != null;
}
