import 'package:bmi_calculator/presentation/widgets/button_base_body_parmeter_picker.dart';
import 'package:flutter/material.dart';

class AgeButtonPicker extends BaseButtonBodyParmeterPicker {
  const AgeButtonPicker({super.key, required this.updateParent});

  final void Function(int) updateParent;

  @override
  State<StatefulWidget> createState() =>
      AgeButtonPickerState(updateParent: updateParent);
}

class AgeButtonPickerState extends BaseButtonBodyParmeterPickerState {
  AgeButtonPickerState({required super.updateParent})
    : super(title: "age", widgetWeight: 1) {
    parameterValue = 30;
    updateParent(parameterValue);
  }
}
