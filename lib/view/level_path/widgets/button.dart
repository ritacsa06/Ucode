import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class Button extends StatelessWidget {
  const Button({
    super.key,
    required this.level,
    required this.isCompleted,
    required this.isCurrentLevel,
    required this.onPressed,
  });

  final int level;
  final bool isCompleted;
  final bool isCurrentLevel;
  final Function() onPressed;

  Color getTextColor() {
    if (isCurrentLevel) {
      return Color.fromRGBO(28, 69, 56, 1.0);
    } else if (!isCompleted) {
      return Colors.grey[800]!; // Agora podes usar qualquer tom!
    }
    return Color.fromRGBO(176, 105, 6, 1.0);
  }

  MaterialColor getButtonColor() {
    if (isCurrentLevel) {
      return Colors.amber;
    } else if (isCompleted) {
      return Colors.amber;
    }
    return Colors.grey;
  }

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.transparent,
        shadowColor: Colors.transparent,
        padding: EdgeInsets.zero,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      ).copyWith(elevation: ButtonStyleButton.allOrNull(0.0)),
      child: Container(
        width: 80,
        height: 80,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: Colors.transparent,
          border: Border.all(color: getButtonColor()),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Container(
          width: 70,
          height: 70,

          decoration: BoxDecoration(
            color: getButtonColor(),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Center(
            child: Text(
              level.toString(),
              style: GoogleFonts.poppins(
                fontSize: 35,
                color: getTextColor(),
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
