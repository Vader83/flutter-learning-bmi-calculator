import 'package:bmi_calculator/presentation/screens/parameters_screen.dart';
import 'package:flutter/material.dart';

class SetParametersButtonNavigation extends StatelessWidget {
  const SetParametersButtonNavigation({super.key});

  @override
  Widget build(BuildContext context) {
    return FilledButton(
      style: FilledButton.styleFrom(shape: RoundedRectangleBorder()),
      onPressed: () => {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => ParametersScreen()),
        ),
      },
      child: Padding(
        padding: EdgeInsetsGeometry.all(16.0),
        child: Text(
          "RE-CALCULATE YOUR BMI",
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.normal),
        ),
      ),
    );
  }
}
