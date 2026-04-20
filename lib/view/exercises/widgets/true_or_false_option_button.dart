import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class TrueOrFalseOptionButton extends StatelessWidget {
  const TrueOrFalseOptionButton({
    super.key,
    required this.text,
    required this.buttonColor,
    required this.onPressed,
  });

  final String text;
  final Color buttonColor;
  final Function() onPressed;

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        minimumSize: const Size(double.infinity, 250),
        backgroundColor: buttonColor,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      ),
      child: Text(
        text,
        style: GoogleFonts.poppins(
          fontSize: 20,
          fontWeight: FontWeight.w500,
          color: Colors.white,
        ),
        textAlign: TextAlign.center,
      ),
    );
  }
}
