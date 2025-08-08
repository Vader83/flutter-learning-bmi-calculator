import 'package:bmi_calculator/core/theme/colors.dart';
import 'package:bmi_calculator/presentation/body_mass_index_page/widgets/custom_stepper.dart';
import 'package:bmi_calculator/presentation/body_mass_index_page/widgets/height_slider.dart';
import 'package:bmi_calculator/presentation/body_mass_index_page/widgets/parameter_input_card.dart';
import 'package:bmi_calculator/presentation/body_mass_index_page/widgets/calculate_bmi_button_navigation.dart';
import 'package:bmi_calculator/presentation/body_mass_index_page/widgets/gender_picker.dart';
import 'package:flutter/material.dart';

class ParametersPage extends StatelessWidget {
  const ParametersPage({super.key});

  static final AppColors appColors = DarkAppColors();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Container(
          padding: EdgeInsets.all(16.0),
          child: Column(
            spacing: 16.0,
            children: [
              GenderPicker(),
              ParameterInputCard(
                title: "height",
                widgetWeight: 2,
                measurementUnit: "cm",
                child: HeightSlider(),
              ),
              Row(
                spacing: 8.0,
                children: [
                  ParameterInputCard(
                    title: "age",
                    widgetWeight: 1,
                    child: CustomStepper(target: StepperTarget.age),
                  ),
                  ParameterInputCard(
                    title: "weight",
                    widgetWeight: 1,
                    child: CustomStepper(target: StepperTarget.weight),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
      appBar: AppBar(
        backgroundColor: appColors.background,
        leading: IconButton(
          icon: Icon(Icons.history_rounded),
          color: appColors.textPrimary,
          iconSize: 32,
          onPressed: () {},
        ),
        title: Text(
          "BMI CALCULATOR",
          style: TextStyle(
            color: appColors.textPrimary,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      bottomNavigationBar: CalculateBmiButtonNavigation(),
    );
  }
}
