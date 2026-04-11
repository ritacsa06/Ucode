class UserLevelsModel {
  final String id;
  final String userId;
  final String levelId;
  final int score;
  final int percentage;
  final bool completed;

  UserLevelsModel({
    required this.id,
    required this.userId,
    required this.levelId,
    required this.score,
    required this.percentage,
    required this.completed,
  });

  factory UserLevelsModel.fromMap(Map<String, dynamic> map) {
    return UserLevelsModel(
      id: map['id'] as String,
      userId: map['user_id'] as String,
      levelId: map['level_id'] as String,
      score: map['score'] as int,
      percentage: map['percentage'] as int,
      completed: map['completed'] as bool,
    );
  }
}
