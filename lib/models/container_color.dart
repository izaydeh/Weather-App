import 'package:flutter/material.dart';

class CardStyle {
  final List<Color> gradient;
  final IconData icon;
  const CardStyle(this.gradient, this.icon);

  static CardStyle styleForTemp(double? t) {
    const blue1 = Color(0xFF6EA8FE);
    const blue2 = Color(0xFF5A7CFB);

    if (t == null) {
      return const CardStyle([blue1, blue2], Icons.wb_cloudy_rounded);
    }
    if (t > 25) {
      return const CardStyle(
        [Color(0xFFFFE082), Color(0xFFFFB300)],
        Icons.wb_sunny_rounded,
      );
    }
    if (t < 10) {
      return const CardStyle(
        [Color(0xFF1E3A8A), Color(0xFF0F2A5F)], 
        Icons.thunderstorm_rounded,
      );
    }
    return const CardStyle([blue1, blue2], Icons.wb_cloudy_rounded);
  }


}