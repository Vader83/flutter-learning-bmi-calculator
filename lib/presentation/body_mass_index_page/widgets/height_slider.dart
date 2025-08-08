import 'package:bmi_calculator/core/theme/colors.dart';
import 'package:bmi_calculator/presentation/body_mass_index_page/cubit/body_mass_index_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HeightSlider extends StatelessWidget {
  const HeightSlider({super.key});

  static final DarkAppColors appColors = DarkAppColors();

  @override
  Widget build(BuildContext context) {
    final BodyMassIndexCubit bodyMassIndexCubit = context
        .read<BodyMassIndexCubit>();

    return BlocBuilder<BodyMassIndexCubit, BodyMassIndexState>(
      builder: (context, state) {
        return Slider(
          activeColor: appColors.textPrimary,
          inactiveColor: appColors.textSecondary,
          thumbColor: appColors.primary,
          value: bodyMassIndexCubit.state.centimeters.toDouble(),
          min: 50,
          max: 230,
          onChanged: (double newValue) => {
            bodyMassIndexCubit.setCentimeters(newValue.round()),
          },
        );
      },
    );
  }
}
