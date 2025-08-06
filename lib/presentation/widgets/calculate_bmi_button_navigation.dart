import 'package:bmi_calculator/domain/models/body_mass_index.dart';
import 'package:bmi_calculator/presentation/screens/result_screen.dart';
import 'package:flutter/material.dart';

class CalculateBmiButtonNavigation extends StatelessWidget {
  const CalculateBmiButtonNavigation({
    super.key,
    required this.calculateCallback,
  });

  final double Function() calculateCallback;
  // final double _bodyMassIndexValue;

  @override
  Widget build(BuildContext context) {
    return FilledButton(
      style: FilledButton.styleFrom(shape: RoundedRectangleBorder()),
      onPressed: () => {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) =>
                ResultScreen(bodyMassIndexValue: calculateCallback()),
          ),
        ),
      },
      child: Padding(
        padding: EdgeInsetsGeometry.all(16.0),
        child: Text(
          "CALCULATE YOUR BMI",
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.normal),
        ),
      ),
    );
  }
}
