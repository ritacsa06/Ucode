class LessonsModel {
  final String id;
  final String levelId;
  final String title;
  final String content;
  final String difficulty;

  LessonsModel({
    required this.id,
    required this.levelId,
    required this.title,
    required this.content,
    required this.difficulty,
  });

  factory LessonsModel.fromMap(Map<String, dynamic> map) {
    return LessonsModel(
      id: map['id'] as String,
      levelId: map['level_id'] as String,
      title: map['title'] as String,
      content: map['content'] as String,
      difficulty: map['difficulty'] as String,
    );
  }
}
