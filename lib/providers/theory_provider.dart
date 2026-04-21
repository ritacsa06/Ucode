import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ucode/model/lessons_model.dart';

final theoryProvider = FutureProvider.family<List<LessonsModel>, String>((ref, levelId) async {
  // Simulamos um pequeno atraso para ver o loading (opcional)
  await Future.delayed(const Duration(milliseconds: 500));

  // Devolvemos uma lista com lições "falsas" para testar o layout
  return [
    LessonsModel(
      id: '1',
      levelId: levelId,
      title: 'Variables',
      content: 'A variable stores a value that can be used later.\n\nExample:\nname = "Alice" # string',
    ),
    LessonsModel(
      id: '2',
      levelId: levelId,
      title: 'Dynamic Typing',
      content: 'In Python, you can change a variable\'s value at any time!',
    ),
  ];
});