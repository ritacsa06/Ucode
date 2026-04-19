import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:ucode/model/exercises_model.dart';
import 'package:ucode/providers/current_language_provider.dart';

final exercisesProvider =
    FutureProvider.family<
      List<ExercisesModel>,
      ({int levelOrder, String languageName})
    >((ref, args) async {
      final supabase = Supabase.instance.client;

      final response = await supabase
          .from('exercises')
          .select('''
        id, 
        type, 
        problem_statement, 
        content,
        level_id,
        levels!inner(
          order,
          languages!inner(name)
        )
      ''')
          .eq('levels.order', args.levelOrder)
          .eq('levels.languages.name', args.languageName)
          .limit(5);

      final data = response as List<dynamic>;

      final exercises = data
          .map((exercise) => ExercisesModel.fromMap(exercise))
          .toList();
      exercises.shuffle();
      return exercises;
    });
