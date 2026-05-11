import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class CompletedProgress {
  final int completed;
  final int total;

  const CompletedProgress({required this.completed, required this.total});

  double get percent => total == 0 ? 0.0 : completed / total;

  String get label => total == 0 ? '0%' : '${(percent * 100).round()}%';
}

final completedProgressProvider = FutureProvider<CompletedProgress>((
  ref,
) async {
  final supabase = Supabase.instance.client;
  final userId = supabase.auth.currentUser?.id;

  if (userId == null) {
    throw Exception('User not authenticated');
  }

  final allLevels = await supabase.from('levels').select('id');

  final totalLevels = allLevels.length;

  if (totalLevels == 0) {
    return const CompletedProgress(completed: 0, total: 0);
  }

  final allUserCompletedLevels = await supabase
      .from('user_levels')
      .select('id')
      .eq('user_id', userId)
      .eq('completed', true);

  return CompletedProgress(
    completed: allUserCompletedLevels.length,
    total: totalLevels,
  );
});
