import 'package:flutter/material.dart';

class AppColors {
  // Brand Colors
  static const Color primary = Color(0xFF5C3D2E); // Deep Brown
  static const Color accent = Color(0xFFC97B63); // Warm Coral
  static const Color secondary = Color(0xFF8B5E3C); // Medium Brown

  // Neutral Colors
  static const Color background = Color(0xFFF8F5F0); // Off-white
  static const Color surface = Color(0xFFFFFFFF); // White
  static const Color text = Color(0xFF1E1E1E); // Dark
  static const Color textMuted = Color(0xFF7A7A7A); // Gray

  // Semantic Colors
  static const Color success = Color(0xFF4CAF50);
  static const Color error = Color(0xFFF44336);
  static const Color warning = Color(0xFFFF9800);
  static const Color info = Color(0xFF2196F3);

  // Shades
  static const Color primaryLight = Color(0xFF8B5E3C);
  static const Color primaryDark = Color(0xFF3D2817);
  static const Color accentLight = Color(0xFFE5A896);
  static const Color accentDark = Color(0xFF9D5A42);

  // Gradients
  static const LinearGradient primaryGradient = LinearGradient(
    colors: [primary, accent],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient accentGradient = LinearGradient(
    colors: [accent, secondary],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  // Opacity
  static Color withOpacity(Color color, double opacity) {
    return color.withOpacity(opacity);
  }
}
