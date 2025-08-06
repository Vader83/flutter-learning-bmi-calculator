import 'package:bmi_calculator/core/theme/colors.dart';
import 'package:flutter/material.dart';

abstract class BaseBodyPrameterPicker extends StatefulWidget {
  const BaseBodyPrameterPicker({super.key});
}

abstract class BaseBodyPrameterPickerState
    extends State<BaseBodyPrameterPicker> {
  int parameterValue = 0;
  final String title;
  final String? measurementUnit;
  final int widgetWeight;
  final void Function(int) updateParent;

  abstract final Widget valueChangeWidget;

  static final DarkAppColors appColors = DarkAppColors();

  BaseBodyPrameterPickerState({
    required this.widgetWeight,
    required this.title,
    required this.measurementUnit,
    required this.updateParent,
  });

  void onValueChanged(int newValue) {
    setState(() {
      parameterValue = newValue;
    });
    updateParent(parameterValue);
  }

  @override
  Widget build(BuildContext context) {
    final textStyle = TextStyle(fontSize: 48.0, fontWeight: FontWeight.bold);
    final secondaryTextStyle = TextStyle(
      fontSize: 24.0,
      fontWeight: FontWeight.bold,
      color: appColors.textSecondary,
    );
    final List<Widget> valueChildren = measurementUnit == null
        ? [Text("$parameterValue", style: textStyle)]
        : [
            Text("$parameterValue", style: textStyle),
            Text(measurementUnit!.toLowerCase(), style: secondaryTextStyle),
          ];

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
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.baseline,
                textBaseline: TextBaseline.alphabetic,
                spacing: 4.0,
                children: valueChildren,
              ),
              valueChangeWidget,
            ],
          ),
        ),
      ),
    );
  }
}
