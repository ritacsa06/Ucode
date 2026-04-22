import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:ucode/model/lessons_model.dart';
import 'package:ucode/model/theory_model.dart';

final theoryProvider =
    FutureProvider.family<
      List<TheoryModel>,
      ({int levelOrder, String languageName})
    >((ref, args) async {
      final supabase = Supabase.instance.client;

      final response = await supabase
          .from('lessons')
          .select('''
        *,
        levels!inner(
          level_order,
          languages!inner(
            name
          )
        )
      ''')
          .eq('levels.level_order', args.levelOrder)
          .eq('levels.languages.name', args.languageName);

      final data = response as List<dynamic>;

      final theory = data.map((lesson) => TheoryModel.fromMap(lesson)).toList();

      return theory;
    });
