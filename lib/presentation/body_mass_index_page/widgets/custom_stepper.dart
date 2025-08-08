import 'package:bmi_calculator/core/theme/colors.dart' show DarkAppColors;
import 'package:bmi_calculator/gen/assets.gen.dart';
import 'package:bmi_calculator/presentation/body_mass_index_page/cubit/body_mass_index_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';

enum StepperTarget { age, weight }

class CustomStepper extends StatelessWidget {
  CustomStepper({super.key, required this.target});

  final StepperTarget target;

  static final DarkAppColors appColors = DarkAppColors();

  final ColorFilter _colorFilter = ColorFilter.mode(
    appColors.textPrimary,
    BlendMode.srcIn,
  );
  late final Widget _minusIcon = SvgPicture.asset(
    Assets.images.minus,
    colorFilter: _colorFilter,
  );
  late final Widget _plusIcon = SvgPicture.asset(
    Assets.images.plus,
    colorFilter: _colorFilter,
  );

  void _startIncrementing(BodyMassIndexCubit cubit) {
    switch (target) {
      case StepperTarget.age:
        cubit.startAgeIncrementing();
        break;
      case StepperTarget.weight:
        cubit.startKilogramsIncrementing();
        break;
    }
  }

  void _startDecrementing(BodyMassIndexCubit cubit) {
    switch (target) {
      case StepperTarget.age:
        cubit.startAgeDecrementing();
        break;
      case StepperTarget.weight:
        cubit.startKilogramsDecrementing();
        break;
    }
  }

  void _stopChanging(BodyMassIndexCubit cubit) {
    cubit.stopChanging();
  }

  void _increaseValue(BodyMassIndexCubit cubit) {
    switch (target) {
      case StepperTarget.age:
        cubit.increaseAge();
        break;
      case StepperTarget.weight:
        cubit.increaseKilograms();
        break;
    }
  }

  void _decreaseValue(BodyMassIndexCubit cubit) {
    switch (target) {
      case StepperTarget.age:
        cubit.decreaseAge();
        break;
      case StepperTarget.weight:
        cubit.decreaseKilograms();
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    final BodyMassIndexCubit bodyMassIndexCubit = context
        .read<BodyMassIndexCubit>();

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      // spacing: ,
      children: [
        GestureDetector(
          onLongPressStart: (_) => {_startDecrementing(bodyMassIndexCubit)},
          onLongPressUp: () => {_stopChanging(bodyMassIndexCubit)},
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: appColors.onSurface,
              shape: CircleBorder(),
            ),
            onPressed: () => {_decreaseValue(bodyMassIndexCubit)},
            child: _minusIcon,
          ),
        ),
        GestureDetector(
          onLongPressStart: (_) => {_startIncrementing(bodyMassIndexCubit)},
          onLongPressUp: () => {_stopChanging(bodyMassIndexCubit)},
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: appColors.onSurface,
              shape: CircleBorder(),
            ),
            onPressed: () => {_increaseValue(bodyMassIndexCubit)},
            child: _plusIcon,
          ),
        ),
      ],
    );
  }
}
