class LevelModel {
  final String id;
  final String languageId;
  final int order;
  final int experience;
  final int lives;

  LevelModel({
    required this.id,
    required this.languageId,
    required this.order,
    required this.experience,
    required this.lives,
  });

  factory LevelModel.fromMap(Map<String, dynamic> map) {
    return LevelModel(
      id: map['id'] as String,
      languageId: map['language_id'] as String,
      order: map['order'] as int,
      experience: map['experience'] as int,
      lives: map['lives'] as int,
    );
  }
}
