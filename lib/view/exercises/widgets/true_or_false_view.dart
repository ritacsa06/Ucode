import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ucode/model/exercises_model.dart';
import 'package:ucode/view/exercises/widgets/true_or_false_option_button.dart';
import 'package:ucode/view/register/widgets/error_message.dart';
import 'package:ucode/widgets/custom_button.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ucode/providers/lives_provider.dart';

class TrueOrFalseView extends ConsumerStatefulWidget {
  const TrueOrFalseView({
    super.key,
    required this.exercise,
    required this.onNext,
  });

  final ExercisesModel exercise;
  final VoidCallback onNext;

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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color.fromRGBO(9, 18, 31, 1.0),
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
                          ? () {
                              if (_selectedIndex ==
                                  widget.exercise.correctAnswerIndex) {
                                widget.onNext();
                              } else {
                                ref.read(livesProvider.notifier).state--;

                                if (ref.read(livesProvider) <= 0) {
                                  ref.read(livesProvider.notifier).state = 3;
                                } else {
                                  showError('Wrong');
                                }
                              }
                            }
                          : () {
                              showError('Please fill all the forms');
                            },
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
