import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ucode/providers/total_xp_provider.dart';

class PercentageBar extends ConsumerWidget {
  static const List<int> levelXpValues = [
    20, // Level 1
    25, // Level 2
    30, // Level 3
    40, // Level 4
    40, // Level 5
    50, // Level 6
    65, // Level 7
    65, // Level 8
    80, // Level 9
    100, // Level 10
  ];

  static const int totalXpPerLanguage = 515;

  static const int totalXpAllLanguages = totalXpPerLanguage * 3;

  final double height;
  final Color backgroundColor;
  final Color progressColor;

  const PercentageBar({
    super.key,
    this.height = 10.0,
    this.backgroundColor = const Color.fromRGBO(255, 255, 255, 0.15),
    this.progressColor = Colors.greenAccent,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final totalXpAsync = ref.watch(totalXpProvider);

    return totalXpAsync.when(
      data: (currentXp) {
        final progress = (currentXp / totalXpAllLanguages).clamp(0.0, 1.0);

        return ClipRRect(
          borderRadius: BorderRadius.circular(10),
          child: LinearProgressIndicator(
            value: progress,
            minHeight: height,
            backgroundColor: backgroundColor,
            valueColor: AlwaysStoppedAnimation<Color>(progressColor),
          ),
        );
      },
      loading: () => ClipRRect(
        borderRadius: BorderRadius.circular(10),
        child: LinearProgressIndicator(
          value: 0,
          minHeight: height,
          backgroundColor: backgroundColor,
          valueColor: AlwaysStoppedAnimation<Color>(progressColor),
        ),
      ),
      error: (error, stack) => ClipRRect(
        borderRadius: BorderRadius.circular(10),
        child: LinearProgressIndicator(
          value: 0,
          minHeight: height,
          backgroundColor: backgroundColor,
          valueColor: const AlwaysStoppedAnimation<Color>(Colors.redAccent),
        ),
      ),
    );
  }
}
