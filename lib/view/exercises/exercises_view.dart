import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ucode/model/level_model.dart';
import 'package:ucode/providers/exercises_provider.dart';
import 'package:ucode/providers/user_progress_provider.dart';
import 'package:ucode/view/exercises/widgets/multiple_choice_view.dart';
import 'package:ucode/view/exercises/widgets/true_or_false_view.dart';
import 'package:ucode/view/exercises/widgets/heart_view.dart';
import 'package:ucode/providers/lives_provider.dart';
import 'package:google_fonts/google_fonts.dart';

class ExercisesView extends ConsumerStatefulWidget {
  const ExercisesView({super.key, required this.level, required this.language});

  final LevelModel level;
  final String language;

  @override
  ConsumerState<ExercisesView> createState() => _ExercisesViewState();
}

class _ExercisesViewState extends ConsumerState<ExercisesView> {
  final PageController _pageController = PageController();

  void _goToNextPage(int currentIndex, int totalItems) async {
    if (currentIndex < totalItems - 1) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeInOut,
      );
    } else {
      try {
        await ref
            .read(userProgressNotifierProvider.notifier)
            .updateLevel(widget.level);

        if (mounted) {
          Navigator.pushNamedAndRemoveUntil(context, '/home', (route) => false);
        }
      } catch (e) {
        debugPrint("Erro ao atualizar progresso: $e");
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final lives = ref.watch(livesProvider);

    final exercisesData = ref.watch(
      exercisesProvider((
        levelOrder: widget.level.order,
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

          return Stack(
            children: [
              PageView.builder(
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
                    return TrueOrFalseView(
                      exercise: ex,
                      onNext: () => _goToNextPage(index, exercises.length),
                    );
                  }
                },
              ),
              Positioned(
                top: 55,
                right: 26,
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const HeartView(size: 30),
                    const SizedBox(width: 4),
                    Text(
                      "$lives",
                      style: GoogleFonts.poppins(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.red,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
