import 'package:flutter/material.dart';

class AppTextStyles {
  static const String _poppinsFontFamily = 'Poppins';
  static const String _interFontFamily = 'Inter';

  // Headings - Poppins Bold
  static const TextStyle heading1 = TextStyle(
    fontFamily: _poppinsFontFamily,
    fontSize: 24,
    fontWeight: FontWeight.bold,
    height: 1.2,
  );

  static const TextStyle heading2 = TextStyle(
    fontFamily: _poppinsFontFamily,
    fontSize: 20,
    fontWeight: FontWeight.bold,
    height: 1.3,
  );

  static const TextStyle heading3 = TextStyle(
    fontFamily: _poppinsFontFamily,
    fontSize: 16,
    fontWeight: FontWeight.bold,
    height: 1.4,
  );

  // Subheading - Poppins SemiBold
  static const TextStyle subheading = TextStyle(
    fontFamily: _poppinsFontFamily,
    fontSize: 14,
    fontWeight: FontWeight.w600,
    height: 1.4,
  );

  // Body Text - Inter Regular
  static const TextStyle bodyLarge = TextStyle(
    fontFamily: _interFontFamily,
    fontSize: 16,
    fontWeight: FontWeight.normal,
    height: 1.5,
  );

  static const TextStyle bodyMedium = TextStyle(
    fontFamily: _interFontFamily,
    fontSize: 14,
    fontWeight: FontWeight.normal,
    height: 1.5,
  );

  static const TextStyle bodySmall = TextStyle(
    fontFamily: _interFontFamily,
    fontSize: 12,
    fontWeight: FontWeight.normal,
    height: 1.5,
  );

  // Caption
  static const TextStyle caption = TextStyle(
    fontFamily: _interFontFamily,
    fontSize: 12,
    fontWeight: FontWeight.normal,
    height: 1.4,
  );

  static const TextStyle captionSmall = TextStyle(
    fontFamily: _interFontFamily,
    fontSize: 10,
    fontWeight: FontWeight.normal,
    height: 1.4,
  );

  // Button Text - Poppins SemiBold
  static const TextStyle button = TextStyle(
    fontFamily: _poppinsFontFamily,
    fontSize: 14,
    fontWeight: FontWeight.w600,
    height: 1.4,
  );

  static const TextStyle buttonSmall = TextStyle(
    fontFamily: _poppinsFontFamily,
    fontSize: 12,
    fontWeight: FontWeight.w600,
    height: 1.4,
  );

  // Label
  static const TextStyle label = TextStyle(
    fontFamily: _interFontFamily,
    fontSize: 12,
    fontWeight: FontWeight.w600,
    height: 1.4,
  );

  // Overline
  static const TextStyle overline = TextStyle(
    fontFamily: _poppinsFontFamily,
    fontSize: 10,
    fontWeight: FontWeight.w600,
    height: 1.4,
    letterSpacing: 0.5,
  );
}
