import 'package:bmi_calculator/core/theme/colors.dart';
import 'package:bmi_calculator/gen/fonts.gen.dart';
import 'package:flutter/material.dart';

class AppTheme {
  static final DarkAppColors _darkColors = DarkAppColors();
  static final ThemeData dark = ThemeData(
    scaffoldBackgroundColor: _darkColors.background,
    // colorScheme: ColorScheme.fromSeed(
    //   seedColor: _darkColors.primary,
    //   surface: Colors.black,
    // ),
    fontFamily: FontFamily.ubuntu,
    cardTheme: CardThemeData(color: _darkColors.surface),
    textTheme: TextTheme(
      bodyLarge: TextStyle(color: _darkColors.textPrimary),
      bodyMedium: TextStyle(color: _darkColors.textPrimary),
      bodySmall: TextStyle(color: _darkColors.textPrimary),
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(backgroundColor: _darkColors.primary),
    ),
  );
}
