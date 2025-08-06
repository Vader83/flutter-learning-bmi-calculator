import 'package:bmi_calculator/core/theme/colors.dart';
import 'package:bmi_calculator/presentation/widgets/base_body_prameter_picker.dart';
import 'package:flutter/material.dart';

abstract class BaseSliderBodyParmeterPicker extends BaseBodyPrameterPicker {
  const BaseSliderBodyParmeterPicker({super.key});
}

abstract class BaseSliderBodyParmeterPickerState
    extends BaseBodyPrameterPickerState {
  BaseSliderBodyParmeterPickerState({
    super.measurementUnit,
    required super.title,
    required super.updateParent,
    required super.widgetWeight,
  });

  static final DarkAppColors appColors = DarkAppColors();

  @override
  Widget get valueChangeWidget => Slider(
    activeColor: appColors.textPrimary,
    inactiveColor: appColors.textSecondary,
    thumbColor: appColors.primary,
    value: parameterValue.toDouble(),
    min: 50,
    max: 230,
    onChanged: (double newValue) => onValueChanged(newValue.round()),
  );
}
