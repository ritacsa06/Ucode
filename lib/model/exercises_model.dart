class ExercisesModel {
  final String id;
  final String levelId;
  final String problemStatement;
  final String type;
  final List<String> options;
  final int correctAnswerIndex;

  ExercisesModel({
    required this.id,
    required this.levelId,
    required this.problemStatement,
    required this.type,
    required this.options,
    required this.correctAnswerIndex,
  });

  factory ExercisesModel.fromMap(Map<String, dynamic> map) {
    final Map<String, dynamic> content =
        map['content'] as Map<String, dynamic>? ?? {};

    return ExercisesModel(
      id: map['id'].toString(),
      levelId: map['level_id'].toString(),
      problemStatement: map['problem_statement'].toString(),
      type: map['type'].toString(),
      options: List<String>.from(content['options'] ?? []),
      correctAnswerIndex: content['answer_index'] ?? -1,
    );
  }
}
