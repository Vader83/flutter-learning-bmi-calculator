import 'package:bmi_calculator/presentation/body_mass_index_page/parameters_page.dart';
import 'package:flutter/material.dart';

class SetParametersButtonNavigation extends StatelessWidget {
  const SetParametersButtonNavigation({super.key});

  @override
  Widget build(BuildContext context) {
    return FilledButton(
      style: FilledButton.styleFrom(shape: RoundedRectangleBorder()),
      onPressed: () => {
        Navigator.pop(
          context,
          MaterialPageRoute(builder: (context) => ParametersPage()),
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
