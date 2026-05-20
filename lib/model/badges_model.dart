class BadgesModel {
  final String id;
  final String name;
  final String description;
  final String condition;
  final String imagePath;

  BadgesModel({
    required this.id,
    required this.name,
    required this.description,
    required this.condition,
    required this.imagePath,
  });

  factory BadgesModel.fromMap(Map<String, dynamic> map) {
    final condition = map['condition'] as String;
    return BadgesModel(
      id: map['id'] as String,
      name: map['name'] as String,
      description: map['description'] as String,
      condition: condition,
      imagePath: map['image_path'] as String? ?? 'assets/badges/$condition.png',
    );
  }
}
