import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ucode/providers/exercises_provider.dart';
import 'package:ucode/view/exercises/widgets/multiple_choice_view.dart';

class ExercisesView extends ConsumerStatefulWidget {
  const ExercisesView({super.key, required this.level, required this.language});

  final int level;
  final String language;

  @override
  ConsumerState<ExercisesView> createState() => _ExercisesViewState();
}

class _ExercisesViewState extends ConsumerState<ExercisesView> {
  final PageController _pageController = PageController();

  void _goToNextPage(int currentIndex, int totalItems) {
    if (currentIndex < totalItems - 1) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeInOut,
      );
    } else {
      ref.invalidate(currentUserLevelProvider);
      
      Navigator.pushNamed(context, '/home');
    }
  }

  @override
  Widget build(BuildContext context) {
    final exercisesData = ref.watch(
      exercisesProvider((
        levelOrder: widget.level,
        languageName: widget.language,
      )),
    );

    return Scaffold(
      body: exercisesData.when(
        error: (error, stack) => Center(child: Text('Erro: $error')),
        loading: () => const Center(child: CircularProgressIndicator()),
        data: (exercises) {
          if (exercises.isEmpty) {
            return const Center(child: Text('An unexpected error occurred'));
          }

          return PageView.builder(
            controller: _pageController,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: exercises.length,
            itemBuilder: (context, index) {
              final ex = exercises[index];

              if (ex.type == 'multiple-choice') {
                return MultipleChoiceView(
                  exercise: ex,
                  onNext: () => _goToNextPage(index, exercises.length),
                );
              } else {
                return MultipleChoiceView(
                  exercise: ex,
                  onNext: () => _goToNextPage(index, exercises.length),
                );
              }
            },
          );
        },
      ),
    );
  }
}
