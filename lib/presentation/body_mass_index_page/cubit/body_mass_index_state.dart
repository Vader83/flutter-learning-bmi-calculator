part of 'body_mass_index_cubit.dart';

class BodyMassIndexState extends Equatable {
  final Gender gender;
  final int age;
  final int centimeters;
  final int kilograms;

  const BodyMassIndexState({
    required this.centimeters,
    required this.kilograms,
    required this.age,
    required this.gender,
  });

  BodyMassIndexState copyWith({
    Gender? gender,
    int? age,
    int? centimeters,
    int? kilograms,
    double? index,
  }) {
    return BodyMassIndexState(
      centimeters: centimeters ?? this.centimeters,
      kilograms: kilograms ?? this.kilograms,
      age: age ?? this.age,
      gender: gender ?? this.gender,
    );
  }

  @override
  List<Object?> get props => [gender, age, centimeters, kilograms];
}
