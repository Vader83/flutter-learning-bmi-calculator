import 'package:bmi_calculator/core/theme/theme.dart';
import 'package:bmi_calculator/presentation/screens/parameters_screen.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(theme: AppTheme.dark, home: ParametersScreen());
  }
}
