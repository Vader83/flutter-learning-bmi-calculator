import 'package:flutter/material.dart';

abstract class AppColors {
  const AppColors({
    required this.primary,
    required this.onSurface,
    required this.surface,
    required this.background,
    required this.textPrimary,
    required this.textSecondary,
  });

  final Color primary;
  final Color background;
  final Color surface;
  final Color onSurface;
  final Color textPrimary;
  final Color textSecondary;
}

class DarkAppColors implements AppColors {
  @override
  Color get background => const Color.fromRGBO(9, 12, 34, 1.0);

  @override
  Color get primary => const Color.fromRGBO(235, 22, 89, 1.0);

  @override
  Color get surface => const Color.fromRGBO(29, 31, 51, 1.0);

  @override
  Color get onSurface => const Color.fromRGBO(37, 39, 71, 1.0);

  @override
  Color get textPrimary => const Color.fromRGBO(255, 255, 255, 1.0);

  @override
  Color get textSecondary => const Color.fromRGBO(137, 139, 154, 1.0);
}
