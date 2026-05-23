// view/profile/widgets/badge_tile.dart
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:ucode/model/badges_model.dart';

class BadgeTile extends StatelessWidget {
  final BadgesModel? badge;
  final bool isUnlocked;

  const BadgeTile({super.key, this.badge, required this.isUnlocked});

  @override
  Widget build(BuildContext context) {
    // Pegamos o caminho do SVG que vem da tabela 'badges' do teu Supabase
    final String? svgPath = badge?.imagePath;

    return Center(
      child: Tooltip(
        message: badge != null
            ? '${badge!.name}: ${badge!.description}'
            : 'Bloqueado',
        child: SizedBox(
          width: 45,
          height: 45,
          child: isUnlocked && svgPath != null
              ? SvgPicture.network(
                  svgPath,
                  fit: BoxFit.contain,
                  placeholderBuilder: (context) =>
                      const CircularProgressIndicator(
                        strokeWidth: 2,
                        color: Color(0xFFF5A623),
                      ),
                )
              : Opacity(
                  opacity: 0.25, // Fica bem apagado se estiver bloqueado
                  child: svgPath != null
                      ? ColorFiltered(
                          // Transforma o SVG colorido original em tons de cinza/silhueta
                          colorFilter: const ColorFilter.mode(
                            Colors.grey,
                            BlendMode.saturation,
                          ),
                          child: SvgPicture.network(
                            svgPath,
                            fit: BoxFit.contain,
                          ),
                        )
                      : const Icon(
                          Icons.workspace_premium_rounded,
                          size: 38,
                          color: Colors.white30,
                        ),
                ),
        ),
      ),
    );
  }
}
