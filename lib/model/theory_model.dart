class TheoryModel {
  final String id;
  final String levelId;
  final String title;
  final String content;

  TheoryModel({
    required this.id,
    required this.levelId,
    required this.title,
    required this.content,
  });

 
  factory TheoryModel.fromMap(Map<String, dynamic> map) {
    return TheoryModel(
      id: map['id'] as String,
      levelId: map['level_id'] as String,
      title: map['title'] as String,
      content: map['content'] as String,
    );
  }
}