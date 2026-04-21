import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ucode/model/lessons_model.dart';


final theoryProvider = FutureProvider.family<List<LessonsModel>, String>((ref, levelId) async {
  return []; 
});