class TheoryModel {
  final String id;
  final String levelId;
  final String title;
  final List<String> pages;

  TheoryModel({
    required this.id,
    required this.levelId,
    required this.title,
    required this.pages,
  });

  factory TheoryModel.fromMap(Map<String, dynamic> map) {
    final Map<String, dynamic> content =
        map['content'] as Map<String, dynamic>? ?? {};

    return TheoryModel(
      id: map['id']?.toString() ?? '',
      levelId: map['level_id']?.toString() ?? '',
      title: map['title']?.toString() ?? '',
      pages: List<String>.from(content['pages'] ?? []),
    );
  }
}
