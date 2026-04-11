class LanguageModel {
  final String id;
  final String name;

  LanguageModel({required this.id, required this.name});

  factory LanguageModel.fromMap(Map<String, dynamic> map) {
    return LanguageModel(id: map['id'] as String, name: map['name'] as String);
  }
}
