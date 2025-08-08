import 'package:bmi_calculator/core/theme/colors.dart';
import 'package:bmi_calculator/presentation/body_mass_index_page/cubit/body_mass_index_cubit.dart';
import 'package:bmi_calculator/presentation/body_mass_index_page/widgets/custom_stepper.dart';
import 'package:bmi_calculator/presentation/body_mass_index_page/widgets/height_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ParameterInputCard extends StatelessWidget {
  const ParameterInputCard({
    required this.child,
    required this.title,
    required this.widgetWeight,
    this.measurementUnit,
    super.key,
  });

  final String title;
  final String? measurementUnit;
  final int widgetWeight;
  final Widget child;

  static final DarkAppColors appColors = DarkAppColors();

  @override
  Widget build(BuildContext context) {
    final textStyle = TextStyle(fontSize: 48.0, fontWeight: FontWeight.bold);
    final secondaryTextStyle = TextStyle(
      fontSize: 24.0,
      fontWeight: FontWeight.bold,
      color: appColors.textSecondary,
    );

    return Expanded(
      flex: widgetWeight,
      child: Card(
        child: Padding(
          padding: EdgeInsetsGeometry.all(16.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                title.toUpperCase(),
                style: TextStyle(
                  fontSize: 24.0,
                  fontWeight: FontWeight.bold,
                  color: appColors.textSecondary,
                ),
              ),
              BlocBuilder<BodyMassIndexCubit, BodyMassIndexState>(
                builder: (context, state) {
                  List<Widget> valueTextChildren = [];

                  if (child is HeightSlider) {
                    valueTextChildren = [
                      Text("${state.centimeters}", style: textStyle),
                      Text(
                        measurementUnit!.toLowerCase(),
                        style: secondaryTextStyle,
                      ),
                    ];
                  } else if (child is CustomStepper) {
                    CustomStepper stepper = child as CustomStepper;
                    valueTextChildren = switch (stepper.target) {
                      StepperTarget.age => [
                        Text("${state.age}", style: textStyle),
                      ],
                      StepperTarget.weight => [
                        Text("${state.kilograms}", style: textStyle),
                      ],
                    };
                  }

                  return Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.baseline,
                    textBaseline: TextBaseline.alphabetic,
                    spacing: 4.0,
                    children: valueTextChildren,
                  );
                },
              ),
              child,
            ],
          ),
        ),
      ),
    );
  }
}
