class UserLevelsModel {
  final String id;
  final String userId;
  final String levelId;
  final bool completed;

  UserLevelsModel({
    required this.id,
    required this.userId,
    required this.levelId,
    required this.completed,
  });

  factory UserLevelsModel.fromMap(Map<String, dynamic> map) {
    return UserLevelsModel(
      id: map['id'] as String,
      userId: map['user_id'] as String,
      levelId: map['level_id'] as String,
      completed: map['completed'] as bool,
    );
  }
}
