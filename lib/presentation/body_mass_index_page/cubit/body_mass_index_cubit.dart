import 'dart:async';

import 'package:bmi_calculator/domain/enums/gender.dart';
import 'package:bmi_calculator/domain/models/body_mass_index.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'body_mass_index_state.dart';

class BodyMassIndexCubit extends Cubit<BodyMassIndexState> {
  BodyMassIndexCubit()
    : super(
        BodyMassIndexState(
          gender: Gender.male,
          age: 15,
          centimeters: 150,
          kilograms: 50,
        ),
      );

  Timer? _timer;

  void setAge(int age) {
    emit(state.copyWith(age: age));
  }

  void startAgeIncrementing() {
    _timer = Timer.periodic(Duration(milliseconds: 100), (_) => increaseAge());
  }

  void startAgeDecrementing() {
    _timer = Timer.periodic(Duration(milliseconds: 100), (_) => decreaseAge());
  }

  void decreaseAge() {
    if (state.age > 0) setAge(state.age - 1);
  }

  void increaseAge() {
    setAge(state.age + 1);
  }

  void setKilograms(int kilograms) {
    emit(state.copyWith(kilograms: kilograms));
  }

  void startKilogramsIncrementing() {
    _timer = Timer.periodic(
      Duration(milliseconds: 100),
      (_) => increaseKilograms(),
    );
  }

  void startKilogramsDecrementing() {
    _timer = Timer.periodic(
      Duration(milliseconds: 100),
      (_) => decreaseKilograms(),
    );
  }

  void decreaseKilograms() {
    if (state.kilograms > 0) setKilograms(state.kilograms - 1);
  }

  void increaseKilograms() {
    setKilograms(state.kilograms + 1);
  }

  void stopChanging() {
    _timer?.cancel();
  }

  void setGender(Gender gender) {
    emit(state.copyWith(gender: gender));
  }

  void setCentimeters(int centimeters) {
    emit(state.copyWith(centimeters: centimeters));
  }

  double calculate() {
    return BodyMassIndex.calculate(state.centimeters, state.kilograms);
  }
}
