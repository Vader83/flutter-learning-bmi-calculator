import 'package:bmi_calculator/core/theme/colors.dart';
import 'package:bmi_calculator/domain/enums/gender.dart';
import 'package:bmi_calculator/gen/assets.gen.dart';
import 'package:bmi_calculator/presentation/body_mass_index_page/cubit/body_mass_index_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
// import 'package:flutter/widgets.dart';

class GenderPicker extends StatelessWidget {
  const GenderPicker({super.key});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      flex: 1,
      child: BlocBuilder<BodyMassIndexCubit, BodyMassIndexState>(
        builder: (context, state) {
          return Row(
            spacing: 8.0,
            children: [
              GenderCard(gender: Gender.male),
              GenderCard(gender: Gender.female),
            ],
          );
        },
      ),
    );
  }
}

class GenderCard extends StatelessWidget {
  final Gender gender;

  static final DarkAppColors appColors = DarkAppColors();

  const GenderCard({super.key, required this.gender});

  @override
  Widget build(BuildContext context) {
    final BodyMassIndexCubit bodyMassIndexCubit = context
        .read<BodyMassIndexCubit>();
    // final bool isCardSelected = gender == context.read<BodyMassIndexCubit>().state.gender;

    final bool isCardSelected = gender == bodyMassIndexCubit.state.gender;

    final Widget genderSvg = _getSvgByGender(gender, isCardSelected);
    final Color? cardTextColor = isCardSelected
        ? null
        : appColors.textSecondary;

    return Expanded(
      child: Card(
        // shape: BoxBorder.all(style: BorderStyle.none),
        clipBehavior: Clip.hardEdge,
        child: InkWell(
          onTap: () => {bodyMassIndexCubit.setGender(gender)},
          child: Padding(
            padding: EdgeInsets.all(8.0),
            child: Column(
              spacing: 8.0,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                genderSvg,
                BlocBuilder<BodyMassIndexCubit, BodyMassIndexState>(
                  builder: (context, state) {
                    return Text(
                      gender.name.toUpperCase(),
                      style: TextStyle(
                        color: cardTextColor,
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _getSvgByGender(Gender gender, bool isCardSelected) {
    ColorFilter colorFilter = ColorFilter.mode(
      isCardSelected ? appColors.textPrimary : appColors.textSecondary,
      BlendMode.srcIn,
    );
    return switch (gender) {
      Gender.male => SvgPicture.asset(
        Assets.images.maleGenderSign,
        colorFilter: colorFilter,
      ),
      Gender.female => SvgPicture.asset(
        Assets.images.femaleGenderSign,
        colorFilter: colorFilter,
      ),
    };
  }
}
