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
      backgroundColor: const Color.fromRGBO(9, 18, 31, 1.0),
      elevation: 0,
      automaticallyImplyLeading: false,

      leading: IconButton(
        icon: const Icon(Icons.close, color: Colors.white),
        onPressed: onClose,
      ),

      title: ClipRRect(
        borderRadius: BorderRadius.circular(10),
        child: LinearProgressIndicator(
          value: progress,
          minHeight: 10,
          backgroundColor: Colors.white24,
          valueColor: const AlwaysStoppedAnimation<Color>(Colors.greenAccent),
        ),
      ),

      actions: [
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.favorite, color: Colors.redAccent, size: 24),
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
        const SizedBox(width: 20), 
      ],
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
