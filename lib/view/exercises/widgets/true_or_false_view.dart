import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ucode/model/exercises_model.dart';
import 'package:ucode/model/level_model.dart';
import 'package:ucode/view/exercises/widgets/review_button.dart';
import 'package:ucode/view/exercises/widgets/true_or_false_option_button.dart';
import 'package:ucode/view/register/widgets/error_message.dart';
import 'package:ucode/widgets/custom_button.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ucode/providers/lives_provider.dart';
import 'package:ucode/view/exercises/widgets/heart_view.dart';

class TrueOrFalseView extends ConsumerStatefulWidget {
  const TrueOrFalseView({
    super.key,
    required this.exercise,
    required this.progress,
    required this.onNext,
    this.level,
    this.language,
  });

  final ExercisesModel exercise;
  final double progress;
  final VoidCallback onNext;
  final LevelModel? level;
  final String? language;

  @override
  ConsumerState<TrueOrFalseView> createState() => _TrueOrFalseViewState();
}

class _TrueOrFalseViewState extends ConsumerState<TrueOrFalseView> {
  int? _selectedIndex;
  String? errorMessage;

  void showError(String message) {
    setState(() {
      errorMessage = message;
    });
    Future.delayed(Duration(seconds: 2), () {
      if (mounted) setState(() => errorMessage = null);
    });
  }

  void _handleAnswerSubmission() {
    if (_selectedIndex == widget.exercise.correctAnswerIndex) {
      widget.onNext();
    } else {
      bool isAlive = ref.read(livesProvider.notifier).loseLife();

      if (!isAlive) {
        Future.microtask(() {
          ref.read(livesProvider.notifier).resetLives();

          showModalBottomSheet(
            // ignore: use_build_context_synchronously
            context: context,
            isDismissible: false, // Impede fechar clicando fora do modal
            enableDrag: false, // Impede fechar arrastando para baixo
            backgroundColor: const Color.fromRGBO(
              9,
              18,
              31,
              1.0,
            ), // Garante a cor de fundo do seu tema
            shape: const RoundedRectangleBorder(
              borderRadius: BorderRadius.vertical(
                top: Radius.circular(24),
              ), // Bordas arredondadas no topo
            ),
            builder: (context) {
              return ReviewTheory(
                onReviewTheory: () {
                  // 1. Primeiro fecha o BottomSheet
                  Navigator.of(context).pop();

                  // 2. Depois redireciona para a teoria
                  Navigator.pushReplacementNamed(
                    context,
                    '/theory',
                    arguments: (level: widget.level, language: widget.language),
                  );
                },
              );
            },
          );
          // ignore: use_build_context_synchronously
        });
      } else {
        showError('Wrong');
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final lives = ref.watch(livesProvider);

    return Scaffold(
      backgroundColor: Color.fromRGBO(9, 18, 31, 1.0),
      appBar: LevelAppBar(
        lives: lives,
        onClose: () => Navigator.pushReplacementNamed(context, '/home'),
        progress: widget.progress, // Placeholder
      ),
      body: Stack(
        children: [
          SafeArea(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 30),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 60),
                  Spacer(),
                  Text(
                    widget.exercise.problemStatement,
                    style: GoogleFonts.poppins(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  SizedBox(height: 40),
                  Row(
                    children: List.generate(2, (index) {
                      final isSelected = _selectedIndex == index;
                      return Expanded(
                        child: Padding(
                          padding: EdgeInsets.only(
                            right: index == 0 ? 10 : 0,
                            left: index == 1 ? 10 : 0,
                          ),
                          child: TrueOrFalseOptionButton(
                            key: ValueKey('exerciseOption-$index'),
                            text: widget.exercise.options[index],
                            buttonColor: isSelected
                                ? Color.fromRGBO(28, 69, 56, 1.0)
                                : Color.fromRGBO(104, 182, 152, 1.0),
                            onPressed: () {
                              setState(() {
                                _selectedIndex = index;
                              });
                            },
                          ),
                        ),
                      );
                    }),
                  ),

                  const Spacer(),

                  Center(
                    child: CustomButton(
                      key: const Key('exerciseSubmitButton'),
                      text: 'Submit',
                      width: 290,
                      height: 45,
                      buttonColor: _selectedIndex != null
                          ? Color.fromRGBO(255, 214, 71, 1.0)
                          : Color.fromRGBO(128, 127, 127, 1),
                      textColor: _selectedIndex != null
                          ? Color.fromRGBO(50, 84, 131, 1.0)
                          : Color.fromRGBO(65, 64, 64, 1),
                      onPressed: _selectedIndex != null
                          ? _handleAnswerSubmission
                          : () => showError('Please fill all the forms'),
                    ),
                  ),
                ],
              ),
            ),
          ),
          if (errorMessage != null)
            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              child: ErrorMessage(text: errorMessage!),
            ),
        ],
      ),
    );
  }
}
