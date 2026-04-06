import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class Button extends StatelessWidget {
  const Button({
    super.key,
    required this.level,
    required this.isCompleted,
    required this.isCurrentLevel,
  });

  final int level;
  final bool isCompleted;
  final bool isCurrentLevel;

  MaterialColor getColor() {
    if (isCurrentLevel) {
      return Colors.green;
    } else if (!isCompleted) {
      return Colors.grey;
    }
    return Colors.amber;
  }

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: () {},
      child: Container(
        width: 80,
        height: 80,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: Colors.transparent,
          border: Border.all(color: isCompleted ? Colors.yellow : Colors.grey),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Container(
          width: 70,
          height: 70,

          decoration: BoxDecoration(
            color: isCompleted ? Colors.yellow : Colors.grey,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Center(
            child: Text(
              level.toString(),
              style: GoogleFonts.poppins(
                fontSize: 35,
                color: getColor(),
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
