import 'package:flutter/material.dart';

class AppColors {
  static const Color blackColor = Colors.black;
  static const Color whiteColor = Colors.white;
  static const Color backgroundColor = Color(0xFFF8FFFF);
  static const Color textColor = Color(0xFF00050A);
  static const Color headinggreyColor = Color(0xFF848484);
  static Gradient get primaryGradient {
    return LinearGradient(
      begin: const Alignment(-0.13, -0.99),
      end: const Alignment(0.13, 0.99),
      colors: [
        const Color(0xFF092866).withOpacity(0.10),
        const Color(0xFF188F8C).withOpacity(0.10),
        const Color(0xFF22BE3E).withOpacity(0.10)
      ],
    );
  }

  static Gradient get secondryGradient {
    return const LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      stops: [0.0, 0.8, 1.0],
      colors: [Color(0xFF092866), Color(0xFF188F8C), Color(0xFF22BE3E)],
    );
  }
}
