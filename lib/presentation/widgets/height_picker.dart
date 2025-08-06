import 'package:bmi_calculator/presentation/widgets/slider_base_body_paramete_picker.dart';

class HeightPicker extends BaseSliderBodyParmeterPicker {
  const HeightPicker({super.key, required this.updateParent});

  final void Function(int) updateParent;

  @override
  HeightPickerState createState() =>
      HeightPickerState(updateParent: updateParent);
}

class HeightPickerState extends BaseSliderBodyParmeterPickerState {
  HeightPickerState({required super.updateParent})
    : super(title: "height", measurementUnit: "cm", widgetWeight: 2) {
    parameterValue = 150;
    updateParent(parameterValue);
  }
}
