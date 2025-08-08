import 'package:bmi_calculator/core/theme/colors.dart';
import 'package:bmi_calculator/domain/models/body_mass_index.dart';
import 'package:bmi_calculator/presentation/body_mass_index_page/cubit/body_mass_index_cubit.dart';
import 'package:bmi_calculator/presentation/body_mass_index_page/widgets/set_parameters_button_navigation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ResultPage extends StatelessWidget {
  ResultPage({super.key});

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

  Widget _bmiValueText(double bmiValue) {
    return Text(
      style: TextStyle(fontSize: 110, fontWeight: FontWeight.bold),
      bmiValue.toStringAsFixed(1),
    );
  }

  late final Widget _bmiNormalRangeText = Text(
    style: TextStyle(fontSize: 16, color: _darkAppColors.textSecondary),
    "Normal BMI range:",
  );

  Widget _bmiNormalRangeValueText() {
    var healthyRange = BodyMassIndex.getRangeForCategory(
      BodyMassIndexCategory.healthyWeight,
    );
    return Text(
      style: TextStyle(fontSize: 16),
      "${healthyRange.lower.toStringAsFixed(1)} - ${healthyRange.upper.toStringAsFixed(1)} kg/m2",
    );
  }

  Widget _resultCard(double bmiValue) {
    return Expanded(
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
              Expanded(child: Center(child: _bmiValueText(bmiValue))),
              Expanded(
                child: Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [_bmiNormalRangeText, _bmiNormalRangeValueText()],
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
  }

  @override
  Widget build(BuildContext context) {
    final BodyMassIndexCubit bodyMassIndexCubit = context
        .read<BodyMassIndexCubit>();

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(32.0),
          child: Column(
            spacing: 16.0,
            children: [
              _yourResultText,
              _resultCard(bodyMassIndexCubit.calculate()),
            ],
          ),
        ),
      ),
      bottomNavigationBar: SetParametersButtonNavigation(),
    );
  }
}
