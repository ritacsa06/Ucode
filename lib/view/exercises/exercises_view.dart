import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ucode/model/level_model.dart';
import 'package:ucode/providers/exercises_provider.dart';
import 'package:ucode/providers/user_progress_provider.dart';
import 'package:ucode/services/badge_check_service.dart';
import 'package:ucode/view/exercises/widgets/multiple_choice_view.dart';
import 'package:ucode/view/exercises/widgets/true_or_false_view.dart';
import 'package:ucode/providers/lives_provider.dart';
import 'package:ucode/widgets/staggered_dots_wave.dart';

class ExercisesView extends ConsumerStatefulWidget {
  const ExercisesView({super.key, required this.level, required this.language});

  final LevelModel level;
  final String language;

  @override
  ConsumerState<ExercisesView> createState() => _ExercisesViewState();
}

class _ExercisesViewState extends ConsumerState<ExercisesView> {
  final PageController _pageController = PageController();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(livesProvider.notifier).resetLives();
    });
  }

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

        final badgeService = BadgeCheckService(ref);

        final unlockedBadge = await badgeService.checkAndUnlockBadge(
          languageName: widget.language,
          completedLevelOrder: widget.level.order,
        );

        if (mounted) {
          Navigator.pushNamedAndRemoveUntil(
            context,
            '/congratulations',
            arguments: (
              language: widget.language,
              level: widget.level,
              unlockedBadge: unlockedBadge,
            ),
            (route) => false,
          );
        }
      } catch (e) {
        debugPrint("Erro ao atualizar progresso: $e");
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final exercisesData = ref.watch(
      exercisesProvider((
        levelOrder: widget.level.order,
        languageName: widget.language,
      )),
    );

    return Scaffold(
      body: exercisesData.when(
        error: (error, stack) => Center(child: Text('Erro: $error')),
        loading: () => const StaggeredDotsWave(),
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
                  progress: 0.2 * index,
                  onNext: () => _goToNextPage(index, exercises.length),
                  level: widget.level,
                  language: widget.language,
                );
              } else {
                return TrueOrFalseView(
                  exercise: ex,
                  progress: 0.2 * index,
                  onNext: () => _goToNextPage(index, exercises.length),
                  level: widget.level,
                  language: widget.language,
                );
              }
            },
          );
        },
      ),
    );
  }
}
