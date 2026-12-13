import 'package:flutter/material.dart';

/// Burgundy and champagne colour palette used across the app.
class AppColors {
  static const Color burgundy = Color(0xFF702C3D);
  static const Color champagne = Color(0xFFF5E6D2);
  static const Color ivory = Color(0xFFFFF9F1);
  static const Color rose = Color(0xFFB98978);
  static const Color charcoal = Color(0xFF30272A);
  static const Color beige = Color(0xFFEAD8C7);
}

/// One place to define how buttons, inputs and app bars look.
ThemeData buildTheme() {
  final border = OutlineInputBorder(
    borderRadius: BorderRadius.circular(16),
    borderSide: const BorderSide(color: AppColors.beige),
  );

  return ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(
      seedColor: AppColors.burgundy,
      primary: AppColors.burgundy,
    ),
    scaffoldBackgroundColor: AppColors.ivory,
    appBarTheme: const AppBarTheme(
      backgroundColor: AppColors.ivory,
      foregroundColor: AppColors.charcoal,
      elevation: 0,
      scrolledUnderElevation: 0,
      centerTitle: true,
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.burgundy,
        foregroundColor: Colors.white,
        minimumSize: const Size.fromHeight(52),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(26),
        ),
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: Colors.white,
      border: border,
      enabledBorder: border,
      focusedBorder: border.copyWith(
        borderSide: const BorderSide(color: AppColors.burgundy, width: 1.5),
      ),
    ),
  );
}
