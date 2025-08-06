import 'package:bmi_calculator/domain/enums/gender.dart';
import 'package:bmi_calculator/domain/models/body_mass_index.dart';
import 'package:bmi_calculator/presentation/widgets/age_button_picker.dart';
import 'package:bmi_calculator/presentation/widgets/calculate_bmi_button_navigation.dart';
import 'package:bmi_calculator/presentation/widgets/gender_picker.dart';
import 'package:bmi_calculator/presentation/widgets/height_picker.dart';
import 'package:bmi_calculator/presentation/widgets/weight_button_picker.dart';
import 'package:flutter/material.dart';

class ParametersScreen extends StatefulWidget {
  const ParametersScreen({super.key});
  @override
  State<StatefulWidget> createState() => _ParametersScreenState();
}

class _ParametersScreenState extends State<ParametersScreen> {
  BodyMassIndex _bmi = BodyMassIndex(Gender.male, 0, 0, 0);
  // BodyMassIndex get bmi => _bmi;

  void _updateAge(int newAge) {
    _bmi = _bmi.copy(age: newAge);
  }

  void _updateWeight(int newKilograms) {
    _bmi = _bmi.copy(kilograms: newKilograms);
  }

  void _updateHeight(int newCentimiters) {
    _bmi = _bmi.copy(centimiters: newCentimiters);
  }

  void _updateGender(Gender newGender) {
    _bmi = _bmi.copy(gender: newGender);
  }

  double calculate() {
    return _bmi.calculate();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Container(
          padding: EdgeInsets.all(16.0),
          child: Column(
            spacing: 16.0,
            children: [
              GenderPicker(updateParent: _updateGender),
              HeightPicker(updateParent: _updateHeight),
              Row(
                spacing: 8.0,
                children: [
                  WeightButtonPicker(updateParent: _updateWeight),
                  AgeButtonPicker(updateParent: _updateAge),
                ],
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: CalculateBmiButtonNavigation(
        calculateCallback: calculate,
      ),
    );
  }
}
