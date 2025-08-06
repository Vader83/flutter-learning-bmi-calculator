import 'package:bmi_calculator/domain/enums/gender.dart';

class BodyMassIndex {
  final Gender gender;
  final int age;
  final int centimiters;
  final int kilograms;

  const BodyMassIndex(this.gender, this.age, this.centimiters, this.kilograms);

  double calculate() {
    double meters = centimiters / 100;
    return kilograms / (meters * meters);
  }

  BodyMassIndex copy({
    Gender? gender,
    int? age,
    int? centimiters,
    int? kilograms,
  }) {
    return BodyMassIndex(
      gender ?? this.gender,
      age ?? this.age,
      centimiters ?? this.centimiters,
      kilograms ?? this.kilograms,
    );
  }

  @override
  String toString() {
    return "gender: $gender ; age: $age ; centimiters: $centimiters ; kilograms $kilograms";
  }
}
