// view/profile/widgets/conquest_section.dart
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ucode/model/badges_model.dart';
import 'package:ucode/view/profile/widgets/badge_tile.dart';

class ConquestsSection extends StatelessWidget {
  final String title;
  final List<BadgesModel> unlockedBadges; // Medalhas que o user já conquistou
  final int totalBadgesCount; // Padrão: 5 medalhas por linha de linguagem

  const ConquestsSection({
    super.key,
    required this.title,
    required this.unlockedBadges,
    this.totalBadgesCount = 5,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: GoogleFonts.poppins(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 10),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          decoration: BoxDecoration(
            color: const Color.fromARGB(47, 255, 255, 255),
            borderRadius: BorderRadius.circular(16),
          ),
          child: GridView.builder(
            physics: const NeverScrollableScrollPhysics(),
            shrinkWrap: true,
            itemCount:
                totalBadgesCount, // Garante que renderiza sempre 5 slots na linha
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 5,
              crossAxisSpacing: 10,
              mainAxisSpacing: 10,
              childAspectRatio: 1,
            ),
            itemBuilder: (context, index) {
              // Se o index atual for menor que a quantidade conquistada, está desbloqueado
              final bool isUnlocked = index < unlockedBadges.length;

              return BadgeTile(
                isUnlocked: isUnlocked,
                // Se tiver a badge conquistada passa o modelo, senão passa null (bloqueado)
                badge: isUnlocked ? unlockedBadges[index] : null,
              );
            },
          ),
        ),
      ],
    );
  }
}
