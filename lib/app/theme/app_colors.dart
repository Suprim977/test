import 'package:flutter/material.dart';

class AppColors {
  AppColors._();

  static const Color primary = Color(0xFF6C5CE7);
  static const Color secondary = Color(0xFFFD79A8);
  static const Color accent = Color(0xFF00CEC9);
  static const Color warning = Color(0xFFFDCB6E);
  static const Color success = Color(0xFF00B894);
  static const Color error = Color(0xFFE84393);

  static const Color background = Color(0xFFF8F7FF);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color surfaceVariant = Color(0xFFF0EEFF);
  static const Color textPrimary = Color(0xFF201E2F);
  static const Color textSecondary = Color(0xFF6C6A7C);
  static const Color textTertiary = Color(0xFF9B98AA);
  static const Color border = Color(0xFFE8E4F6);

  static const Color darkBackground = Color(0xFF12101C);
  static const Color darkSurface = Color(0xFF1C1930);
  static const Color darkSurfaceVariant = Color(0xFF28233F);
  static const Color darkTextPrimary = Color(0xFFF5F2FF);
  static const Color darkTextSecondary = Color(0xFFC5BEDD);
  static const Color darkBorder = Color(0xFF35304F);

  static const Color white30 = Color(0x4DFFFFFF);
  static const Color black20 = Color(0x33000000);

  static const LinearGradient primaryGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [primary, secondary],
  );

  static const LinearGradient backgroundGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [background, surface],
  );

  static const LinearGradient accentGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [accent, primary],
  );

  static const List<BoxShadow> cardShadow = [
    BoxShadow(color: Color(0x1A6C5CE7), blurRadius: 24, offset: Offset(0, 10)),
  ];

  static const List<BoxShadow> buttonShadow = [
    BoxShadow(color: Color(0x406C5CE7), blurRadius: 18, offset: Offset(0, 8)),
  ];

  static const List<BoxShadow> softShadow = [
    BoxShadow(color: Color(0x10000000), blurRadius: 16, offset: Offset(0, 8)),
  ];
}
