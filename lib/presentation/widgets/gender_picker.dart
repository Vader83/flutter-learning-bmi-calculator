import 'package:bmi_calculator/core/theme/colors.dart';
import 'package:bmi_calculator/domain/enums/gender.dart';
import 'package:bmi_calculator/gen/assets.gen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
// import 'package:flutter/widgets.dart';

class GenderPicker extends StatefulWidget {
  const GenderPicker({super.key, required this.updateParent});

  final void Function(Gender) updateParent;

  @override
  State<StatefulWidget> createState() =>
      GenderPickerState(updateParent: updateParent);
}

class GenderPickerState extends State<GenderPicker> {
  final void Function(Gender) updateParent;
  final Map<Gender, bool> _selections = {
    Gender.male: true,
    Gender.female: false,
  };
  Gender _gender = Gender.male;

  GenderPickerState({required this.updateParent}) {
    updateParent(_gender);
  }

  void _chooseGender(Gender gender) {
    setState(() {
      _gender = gender;
      _selections.updateAll((key, value) => value = false);
      _selections[gender] = true;
    });
    updateParent(_gender);
  }

  @override
  Widget build(BuildContext context) {
    return Expanded(
      flex: 1,
      child: Row(
        spacing: 8.0,
        children: [
          GenderCard(
            gender: Gender.male,
            isSelected: _selections[Gender.male]!,
            onTap: _chooseGender,
          ),
          GenderCard(
            gender: Gender.female,
            isSelected: _selections[Gender.female]!,
            onTap: _chooseGender,
          ),
        ],
      ),
    );
  }
}

class GenderCard extends StatelessWidget {
  final Gender gender;
  final bool isSelected;
  final Function(Gender) onTap;
  static final DarkAppColors appColors = DarkAppColors();

  const GenderCard({
    super.key,
    required this.gender,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final Widget genderSvg = _getSvgByGender(gender);
    final Color? cardTextColor = !isSelected ? appColors.textSecondary : null;

    return Expanded(
      child: Card(
        // shape: BoxBorder.all(style: BorderStyle.none),
        clipBehavior: Clip.hardEdge,
        child: InkWell(
          onTap: () => {onTap(gender)},
          child: Padding(
            padding: EdgeInsets.all(8.0),
            child: Column(
              spacing: 8.0,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                genderSvg,
                Text(
                  gender.name.toUpperCase(),
                  style: TextStyle(
                    color: cardTextColor,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _getSvgByGender(Gender gender) {
    ColorFilter colorFilter = ColorFilter.mode(
      isSelected ? appColors.textPrimary : appColors.textSecondary,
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
