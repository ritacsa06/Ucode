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
    final String? svgPath = badge?.imagePath;

    return Center(
      child: Tooltip(
        message: isUnlocked && badge != null
            ? '${badge!.name}: ${badge!.description}'
            : (badge != null ? badge!.name : 'Conquista Bloqueada'),
        child: SizedBox(
          width: 45,
          height: 45,
          child: _buildBadgeContent(svgPath),
        ),
      ),
    );
  }

  /// Função auxiliar para desenhar o conteúdo do slot evitando duplicados e erros
  Widget _buildBadgeContent(String? svgPath) {
    // Corrige qualquer gralha de digitação '.svf' vinda da BD para o formato correto '.svg'
    final cleanPath = svgPath?.replaceAll('.svf', '.svg');

    // CASO 1: Está desbloqueado e temos o caminho do Asset local
    if (isUnlocked && cleanPath != null && cleanPath.isNotEmpty) {
      return SvgPicture.asset(
        cleanPath,
        fit: BoxFit.contain,
        placeholderBuilder: (context) => const Center(
          child: SizedBox(
            width: 20,
            height: 20,
            child: CircularProgressIndicator(
              strokeWidth: 2,
              color: Color(0xFFF5A623),
            ),
          ),
        ),
        errorBuilder: (context, error, stackTrace) {
          print("Erro ao encontrar o Asset SVG ($cleanPath): $error");
          return const Icon(
            Icons.workspace_premium_rounded,
            size: 32,
            color: Color(0xFFF5A623),
          );
        },
      );
    }

    // CASO 2: Está bloqueado MAS temos o caminho do Asset (Silhueta Cinzenta)
    if (!isUnlocked && cleanPath != null && cleanPath.isNotEmpty) {
      return Opacity(
        opacity: 0.25,
        child: ColorFiltered(
          colorFilter: const ColorFilter.mode(
            Colors.grey,
            BlendMode.saturation,
          ),
          child: SvgPicture.asset(
            cleanPath,
            fit: BoxFit.contain,
            errorBuilder: (context, error, stackTrace) => const Icon(
              Icons.lock_outline_rounded,
              size: 32,
              color: Colors.white,
            ),
          ),
        ),
      );
    }

    // CASO 3: O slot está bloqueado e o badge é null (Plano B Visual Seguro - Cadeado)
    return const Opacity(
      opacity: 0.3,
      child: Icon(
        Icons.lock_outline_rounded,
        size: 32,
        color: Colors.white,
      ),
    );
  }
}