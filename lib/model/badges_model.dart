class BadgesModel {
  final String id;
  final String name;
  final String description;
  final String condition;

  BadgesModel({
    required this.id,
    required this.name,
    required this.description,
    required this.condition,
  });

  factory BadgesModel.fromMap(Map<String, dynamic> map) {
    return BadgesModel(
      id: map['id'] as String,
      name: map['name'] as String,
      description: map['description'] as String,
      condition: map['condition'] as String,
    );
  }
}
