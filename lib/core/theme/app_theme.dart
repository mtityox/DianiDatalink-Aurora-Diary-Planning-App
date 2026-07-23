import 'package:flutter/material.dart';
import 'app_colors.dart';
import 'app_typography.dart';

class AppTheme {
  AppTheme._();

  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      primaryColor: AppColors.primary,
      scaffoldBackgroundColor: AppColors.backgroundLight,
      colorScheme: const ColorScheme.light(
        primary: AppColors.primary,
        secondary: AppColors.accentGold,
        tertiary: AppColors.accentLavender,
        surface: AppColors.surfaceLight,
        error: AppColors.error,
      ),
      textTheme: AppTypography.createTextTheme(false),
      appBarTheme: AppBarTheme(
        backgroundColor: AppColors.backgroundLight,
        elevation: 0,
        titleTextStyle: AppTypography.heading2.copyWith(color: AppColors.textPrimaryLight),
      ),
    );
  }

  static ThemeData get darkTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      primaryColor: AppColors.primary,
      scaffoldBackgroundColor: AppColors.backgroundDark,
      colorScheme: const ColorScheme.dark(
        primary: AppColors.primary,
        secondary: AppColors.accentGold,
        tertiary: AppColors.accentLavender,
        surface: AppColors.surfaceDark,
        error: AppColors.error,
      ),
      textTheme: AppTypography.createTextTheme(true),
      appBarTheme: AppBarTheme(
        backgroundColor: AppColors.backgroundDark,
        elevation: 0,
        titleTextStyle: AppTypography.heading2.copyWith(color: AppColors.textPrimaryDark),
      ),
    );
  }
}
