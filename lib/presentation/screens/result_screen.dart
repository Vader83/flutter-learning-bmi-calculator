import 'package:bmi_calculator/core/theme/colors.dart';
import 'package:bmi_calculator/presentation/widgets/set_parameters_button_navigation.dart';
import 'package:flutter/material.dart';

class ResultScreen extends StatelessWidget {
  ResultScreen({super.key, required double bodyMassIndexValue})
    : _bodyMassIndexValue = bodyMassIndexValue;
  final double _bodyMassIndexValue;

  final DarkAppColors _darkAppColors = DarkAppColors();

  final Widget _yourResultText = Text(
    "Your Result",
    style: TextStyle(fontSize: 48, fontWeight: FontWeight.bold),
  );

  final Widget _bmiStateText = Text(
    style: TextStyle(
      fontSize: 24,
      fontWeight: FontWeight.bold,
      color: Colors.green,
    ),
    "NORMAL",
  );

  late final Widget _bmiValueText = Text(
    style: TextStyle(fontSize: 110, fontWeight: FontWeight.bold),
    _bodyMassIndexValue.toStringAsFixed(1),
  );

  late final Widget _bmiNormalRangeText = Text(
    style: TextStyle(fontSize: 16, color: _darkAppColors.textSecondary),
    "Normal BMI range:",
  );

  final Widget _bmiNormalRangeValueText = Text(
    style: TextStyle(fontSize: 16),
    "18.5 - 25 kg/m2",
  );

  late final Widget _resultCard = Expanded(
    child: Card(
      child: Padding(
        padding: EdgeInsetsGeometry.all(32.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Row(),
            Expanded(
              child: Align(
                alignment: AlignmentGeometry.directional(0, 0),
                child: _bmiStateText,
              ),
            ),
            Expanded(child: Center(child: _bmiValueText)),
            Expanded(
              child: Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [_bmiNormalRangeText, _bmiNormalRangeValueText],
                ),
              ),
            ),
            Expanded(child: Text("You have a normal body, probably...")),

            FilledButton(
              style: FilledButton.styleFrom(
                shape: LinearBorder(),
                backgroundColor: _darkAppColors.onSurface,
              ),
              onPressed: () => {},
              child: Padding(
                padding: EdgeInsetsGeometry.all(16.0),
                child: Text("SAVE RESULT"),
              ),
            ),
          ],
        ),
      ),
    ),
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(32.0),
          child: Column(
            spacing: 16.0,
            children: [_yourResultText, _resultCard],
          ),
        ),
      ),
      bottomNavigationBar: SetParametersButtonNavigation(),
    );
  }
}
