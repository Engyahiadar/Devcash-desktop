// lib/common/theme.dart
import 'package:flutter/material.dart';

class AppColors {
  // Core colors
  static const golden = Color(0xFFF8CE4E);
  static const nightBlue = Color(0xFF212C42);
  static const backgroundLight = Color(0xFFF0F2F5);
  static const backgroundDark = Color(0xFF1C202C);
  static const white = Colors.white;
  static const black54 = Colors.black54;
}

class AppTheme {
  static final lightTheme = ThemeData(
    brightness: Brightness.light,
    primaryColor: AppColors.nightBlue,
    scaffoldBackgroundColor: AppColors.backgroundLight,
    colorScheme: ColorScheme.light(
      primary: AppColors.nightBlue,
      secondary: AppColors.golden,
    ),
    textTheme: const TextTheme(
      displayLarge: TextStyle(
        fontSize: 32,
        fontWeight: FontWeight.bold,
        color: AppColors.nightBlue,
      ),
      titleLarge: TextStyle(
        fontSize: 12,
        color: AppColors.black54,
      ),
      bodyLarge: TextStyle(
        fontSize: 16,
        color: AppColors.black54,
      ),
    ),
  );

  static final darkTheme = ThemeData(
    brightness: Brightness.dark,
    primaryColor: AppColors.nightBlue,
    scaffoldBackgroundColor: AppColors.backgroundDark,
    colorScheme: ColorScheme.dark(
      primary: AppColors.nightBlue,
      secondary: AppColors.golden,
    ),
    textTheme: const TextTheme(
      displayLarge: TextStyle(
        fontSize: 32,
        fontWeight: FontWeight.bold,
        color: AppColors.golden,
      ),
      titleLarge: TextStyle(
        fontSize: 12,
        color: AppColors.white,
      ),
      bodyLarge: TextStyle(
        fontSize: 16,
        color: AppColors.black54,
      ),
    ),
  );
}
