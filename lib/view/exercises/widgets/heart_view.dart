import 'package:flutter/material.dart';

class HeartView extends StatelessWidget {
  final double size;
  final Color color;

  const HeartView({super.key, this.size = 100.0, this.color = Colors.red});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Icon(Icons.favorite, size: size, color: color),
    );
  }
}
