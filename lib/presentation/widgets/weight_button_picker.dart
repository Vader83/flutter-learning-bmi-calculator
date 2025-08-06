import 'package:bmi_calculator/presentation/widgets/button_base_body_parmeter_picker.dart';
import 'package:flutter/src/widgets/framework.dart';

class WeightButtonPicker extends BaseButtonBodyParmeterPicker {
  const WeightButtonPicker({super.key, required this.updateParent});

  final void Function(int) updateParent;

  @override
  State<StatefulWidget> createState() =>
      WeightButtonPickerState(updateParent: updateParent);
}

class WeightButtonPickerState extends BaseButtonBodyParmeterPickerState {
  WeightButtonPickerState({required super.updateParent})
    : super(title: "weight", widgetWeight: 1, measurementUnit: "kg") {
    parameterValue = 50;
    updateParent(parameterValue);
  }
}
