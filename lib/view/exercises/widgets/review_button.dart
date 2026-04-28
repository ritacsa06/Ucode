import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ucode/widgets/custom_button.dart';

class WrongAnswerBar extends StatelessWidget {
  const WrongAnswerBar({super.key, required this.onReviewTheory});

  final VoidCallback onReviewTheory;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
      decoration: const BoxDecoration(
        color: Color(0xFF7B1D1D), // dark red
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            'Wrong Answer!',
            style: GoogleFonts.poppins(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          CustomButton(
            text: 'Review Theory',
            width: double.infinity,
            height: 14,
            buttonColor: const Color(0xFFFDD835),
            textColor: const Color(0xFF1A1A2E),
            onPressed: onReviewTheory,
          ),
        ],
      ),
    );
  }
}
