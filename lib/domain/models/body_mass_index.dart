import 'package:bmi_calculator/domain/enums/gender.dart';

enum BodyMassIndexCategory {
  severelyUnderweight,
  underweight,
  healthyWeight,
  overweight,
  obesityClass1,
  obesityClass2,
  obesityClass3,
}

class BodyMassIndexCategoryRage {
  final double lower;
  final double upper;

  const BodyMassIndexCategoryRage({required this.lower, required this.upper});
}

class BodyMassIndex {
  final Gender gender;
  final int age;
  final int centimeters;
  final int kilograms;
  final double index;
  late final BodyMassIndexCategory category;

  BodyMassIndex(this.gender, this.age, this.centimeters, this.kilograms)
    : index = BodyMassIndex.calculate(centimeters, kilograms) {
    category = BodyMassIndex.getCategory(index);
  }

  static double calculate(int centimeters, int kilograms) {
    double meters = centimeters / 100;
    return kilograms / (meters * meters);
  }

  static BodyMassIndexCategory getCategory(double bmiValue) {
    return switch (bmiValue) {
      > 0 && < 16 => BodyMassIndexCategory.severelyUnderweight,
      >= 16 && < 18.5 => BodyMassIndexCategory.underweight,
      >= 18.5 && < 25 => BodyMassIndexCategory.healthyWeight,
      >= 25 && < 30 => BodyMassIndexCategory.overweight,
      >= 30 && < 35 => BodyMassIndexCategory.obesityClass1,
      >= 35 && < 40 => BodyMassIndexCategory.obesityClass2,
      > 40 => BodyMassIndexCategory.obesityClass3,
      double() => throw ArgumentError(bmiValue),
    };
  }

  static BodyMassIndexCategoryRage getRangeForCategory(
    BodyMassIndexCategory category,
  ) {
    return switch (category) {
      BodyMassIndexCategory.severelyUnderweight => BodyMassIndexCategoryRage(
        lower: 0,
        upper: 16,
      ),
      BodyMassIndexCategory.underweight => BodyMassIndexCategoryRage(
        lower: 16,
        upper: 18.5,
      ),
      BodyMassIndexCategory.healthyWeight => BodyMassIndexCategoryRage(
        lower: 18.5,
        upper: 25,
      ),
      BodyMassIndexCategory.overweight => BodyMassIndexCategoryRage(
        lower: 25,
        upper: 30,
      ),
      BodyMassIndexCategory.obesityClass1 => BodyMassIndexCategoryRage(
        lower: 30,
        upper: 35,
      ),
      BodyMassIndexCategory.obesityClass2 => BodyMassIndexCategoryRage(
        lower: 35,
        upper: 40,
      ),
      BodyMassIndexCategory.obesityClass3 => BodyMassIndexCategoryRage(
        lower: 40,
        upper: double.infinity,
      ),
    };
  }

  BodyMassIndex copy({
    Gender? gender,
    int? age,
    int? centimeters,
    int? kilograms,
  }) {
    return BodyMassIndex(
      gender ?? this.gender,
      age ?? this.age,
      centimeters ?? this.centimeters,
      kilograms ?? this.kilograms,
    );
  }

  @override
  String toString() {
    return "gender: $gender ; age: $age ; centimeters: $centimeters ; kilograms $kilograms";
  }
}
