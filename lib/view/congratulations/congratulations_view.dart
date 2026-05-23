import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ucode/model/level_model.dart';
import 'package:ucode/model/badges_model.dart'; // Importação do modelo
import 'package:ucode/providers/current_user_level_provider.dart';
import 'package:ucode/view/profile/widgets/percentage_bar.dart';
import 'package:ucode/widgets/app_bar.dart';
import 'package:ucode/widgets/custom_button.dart';

class CongratulationsView extends ConsumerStatefulWidget {
  const CongratulationsView({
    super.key,
    required this.language,
    required this.level,
    this.unlockedBadge, // Adicionado como parâmetro opcional no construtor
  });

  final String language;
  final LevelModel level;
  final BadgesModel? unlockedBadge; // Propriedade que guarda a medalha obtida

  @override
  ConsumerState<CongratulationsView> createState() =>
      _CongratulationsViewState();
}

class _CongratulationsViewState extends ConsumerState<CongratulationsView> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromRGBO(9, 18, 31, 1.0),
      appBar: CustomAppBar(color: const Color.fromARGB(0, 9, 18, 31)),
      body: Center(
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                "Congratulations!",
                style: GoogleFonts.poppins(
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 32),
              Text(
                'You have completed the level!',
                style: GoogleFonts.poppins(
                  fontSize: 15,
                  fontWeight: FontWeight.w500,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 32),
              Text(
                '+${widget.level.experience} XP',
                style: GoogleFonts.poppins(
                  fontSize: 15,
                  fontWeight: FontWeight.normal,
                  color: Colors.white,
                ),
              ),

              // ==================== BLOCO DINÂMICO DA BADGE ====================
              if (widget.unlockedBadge != null) ...[
                const SizedBox(height: 32),
                Text(
                  "🎉 Nova Conquista Desbloqueada! 🎉",
                  style: GoogleFonts.poppins(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.amber,
                  ),
                ),
                const SizedBox(height: 16),
                SizedBox(
                  width: 100,
                  height: 100,
                  child: SvgPicture.asset(
                    widget.unlockedBadge!.imagePath
                        .replaceAll('.svf', '.svg')
                        .trim(),
                    fit: BoxFit.contain,
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  widget.unlockedBadge!.name,
                  style: GoogleFonts.poppins(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 32.0,
                    vertical: 4,
                  ),
                  child: Text(
                    widget.unlockedBadge!.description,
                    textAlign: TextAlign.center,
                    style: GoogleFonts.poppins(
                      fontSize: 12,
                      color: Colors.white70,
                    ),
                  ),
                ),
              ],

              // ================================================================
              const SizedBox(
                height: 40,
              ), // Reduzido de 94 para encaixar bem a badge
              Text(
                'Your progress has been updated',
                style: GoogleFonts.poppins(
                  fontSize: 15,
                  fontWeight: FontWeight.normal,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 24),
              const PercentageBar(width: 250, height: 15, borderRadius: 20),
              const SizedBox(
                height: 40,
              ), // Reduzido para evitar quebra de layout/overflow

              CustomButton(
                text: 'Next Level',
                onPressed: () async {
                  final nextLevel = await ref.refresh(
                    currentUserLevelProvider.future,
                  );

                  if (!context.mounted) return;

                  Navigator.pushReplacementNamed(
                    context,
                    '/theory',
                    arguments: (level: nextLevel, language: widget.language),
                  );
                },
                width: 290,
                height: 45,
                buttonColor: const Color.fromARGB(255, 255, 215, 0),
                textColor: const Color.fromARGB(255, 50, 84, 131),
              ),
              TextButton(
                onPressed: () {
                  Navigator.pushReplacementNamed(context, '/home');
                },
                child: Text(
                  'Go back to home page',
                  style: GoogleFonts.poppins(
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                    color: const Color.fromARGB(255, 240, 154, 33),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
