import 'package:arenaticket_app/app/theme/app_colors.dart';
import 'package:flutter/material.dart';

extension ThemeColorsExtension on BuildContext {
  bool get isDarkMode => Theme.of(this).brightness == Brightness.dark;

  Color get textPrimary =>
      isDarkMode ? AppColors.darkTextPrimary : AppColors.textPrimary;

  Color get textSecondary =>
      isDarkMode ? AppColors.darkTextSecondary : AppColors.textSecondary;

  Color get textTertiary =>
      isDarkMode ? AppColors.darkTextSecondary : AppColors.textTertiary;

  Color get backgroundColor =>
      isDarkMode ? AppColors.darkBackground : AppColors.background;

  Color get surfaceColor =>
      isDarkMode ? AppColors.darkSurface : AppColors.surface;

  Color get surfaceVariantColor =>
      isDarkMode ? AppColors.darkSurfaceVariant : AppColors.surfaceVariant;

  Color get borderColor => isDarkMode ? AppColors.darkBorder : AppColors.border;

  List<BoxShadow> get cardShadow => AppColors.cardShadow;

  List<BoxShadow> get softShadow => AppColors.softShadow;
}
