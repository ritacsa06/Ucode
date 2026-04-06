class ExercisesModel {
  final String id;
  final String levelId;
  final String problemStatement;
  final String solution;
  final String difficulty;

  ExercisesModel({
    required this.id,
    required this.levelId,
    required this.problemStatement,
    required this.solution,
    required this.difficulty,
  });

  factory ExercisesModel.fromMap(Map<String, dynamic> map) {
    return ExercisesModel(
      id: map['id'] as String,
      levelId: map['level_id'] as String,
      problemStatement: map['problem_statement'] as String,
      solution: map['solution'] as String,
      difficulty: map['difficulty'] as String,
    );
  }
}
