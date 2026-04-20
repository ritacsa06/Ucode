class UserLanguagesModel {
  final String id;
  final String userId;
  final String languageId;
  final int xp;

  UserLanguagesModel({
    required this.id,
    required this.userId,
    required this.languageId,
    required this.xp,
  });

  factory UserLanguagesModel.fromMap(Map<String, dynamic> map) {
    return UserLanguagesModel(
      id: map['id'] as String,
      userId: map['user_id'] as String,
      languageId: map['language_id'] as String,
      xp: (map['xp'] ?? 0) as int,
    );
  }
}
