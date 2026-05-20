class UserBadgesModel {
  final String id;
  final String userId;
  final String badgeId;
  final DateTime? earnedAt;

  UserBadgesModel({
    required this.id,
    required this.userId,
    required this.badgeId,
    this.earnedAt,
  });

  factory UserBadgesModel.fromMap(Map<String, dynamic> map) {
    return UserBadgesModel(
      id: map['id'] as String,
      userId: map['user_id'] as String,
      badgeId: map['badge_id'] as String,
      earnedAt: map['earned_at'] != null
          ? DateTime.parse(map['earned_at'] as String)
          : null,
    );
  }
}
