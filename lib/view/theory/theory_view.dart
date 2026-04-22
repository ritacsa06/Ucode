import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod/src/framework.dart';
import 'package:ucode/model/level_model.dart';
import 'package:ucode/providers/theory_provider.dart';
import 'package:ucode/providers/user_progress_provider.dart';

class TheoryView extends ConsumerStatefulWidget {
  const TheoryView({super.key, required this.level, required this.language});

  final LevelModel level;
  final String language;

  @override
  ConsumerState<TheoryView> createState() => _TheoryViewState();
}


class _TheoryViewState extends ConsumerState<TheoryView> {
  final PageController _pageController = PageController();

  void _goToNextPage(int currentIndex, int totalItems) async {
    if (currentIndex < totalItems - 1) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeInOut,
      );
    } else {
      try {
        
        Navigator.pushNamed(context, '/exercises',  arguments: (
            level: widget.level.order,
            language: widget.language,
            ),);
       
      } catch (e) {
        debugPrint("Erro ao atualizar progresso: $e");
      }
    }
  }
  @override
  Widget build(BuildContext context) {
    final theoryData = ref.watch(
      theoryProvider((
        levelOrder: widget.level.order,
        languageName: widget.language,
      )),
    );

    return Scaffold(
      body: theoryData.when(
        error: (error, stack) => Center(child: Text('Erro: $error')),
        loading: () => const Center(child: CircularProgressIndicator()),
        data: (theory) {
          if (theory.isEmpty) {
            return const Center(child: Text('An unexpected error occurred'));
          }
           return PageView.builder(
            controller: _pageController,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: theory.first.content.length,
            itemBuilder: (context, index) {
              final ex = theory[index];
            },
          );
        },
      ),
    );
  }
}
