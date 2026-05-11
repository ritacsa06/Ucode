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

  final double width;
  final double height;
  final double left;
  final double borderRadius;
  final double? progress;
  final Color backgroundColor;
  final Color progressColor;

  const PercentageBar({
    super.key,
    this.width = double.infinity,
    this.height = 10.0,
    this.left = 0,
    this.borderRadius = 20.0,
    this.progress,
    this.backgroundColor = const Color.fromRGBO(255, 255, 255, 0.15),
    this.progressColor = Colors.greenAccent,
  });

  Widget _buildIndicator(double value) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(borderRadius),
      child: LinearProgressIndicator(
        value: value.clamp(0.0, 1.0),
        minHeight: height,
        backgroundColor: backgroundColor,
        valueColor: AlwaysStoppedAnimation<Color>(progressColor),
      ),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (progress != null) {
      return SizedBox(width: width, child: _buildIndicator(progress!));
    }

    final totalXpAsync = ref.watch(totalXpProvider);

    return SizedBox(
      width: width,
      child: totalXpAsync.when(
        data: (currentXp) {
          final progressValue = (currentXp / totalXpAllLanguages).clamp(
            0.0,
            1.0,
          );
          return _buildIndicator(progressValue);
        },
        loading: () => _buildIndicator(0),
        error: (error, stack) => ClipRRect(
          borderRadius: BorderRadius.circular(borderRadius),
          child: LinearProgressIndicator(
            value: 0,
            minHeight: height,
            backgroundColor: backgroundColor,
            valueColor: const AlwaysStoppedAnimation<Color>(Colors.redAccent),
          ),
        ),
      ),
    );
  }
}
