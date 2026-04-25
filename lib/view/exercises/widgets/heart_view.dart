import 'package:flutter/material.dart';

class LevelAppBar extends StatelessWidget implements PreferredSizeWidget {
  final int lives;
  final VoidCallback onClose;
  final double progress; // Value between 0.0 and 1.0

  const LevelAppBar({
    super.key,
    required this.lives,
    required this.onClose,
    this.progress = 0.0, // Default to 0 for now
  });

  @override
  Widget build(BuildContext context) {
    return AppBar(
      // Matching the color and elevation of your CustomAppBar
      backgroundColor: const Color.fromRGBO(24, 59, 110, 1),
      elevation: 2,
      automaticallyImplyLeading: false,
      
      // 1. The "X" button to exit
      leading: IconButton(
        icon: const Icon(Icons.close, color: Colors.white),
        onPressed: onClose,
      ),

      // 2. The Progress Bar placeholder
      title: ClipRRect(
        borderRadius: BorderRadius.circular(10),
        child: LinearProgressIndicator(
          value: progress,
          minHeight: 10,
          backgroundColor: Colors.white24,
          valueColor: const AlwaysStoppedAnimation<Color>(Colors.greenAccent),
        ),
      ),

      // 3. The Lives UI
      actions: [
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(
              Icons.favorite,
              color: Colors.redAccent,
              size: 24,
            ),
            const SizedBox(width: 8),
            Text(
              '$lives',
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ],
        ),
        const SizedBox(width: 20), // Right padding to match design
      ],
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}