import 'package:bmi_calculator/presentation/body_mass_index_page/children/result_page/result_page.dart';
import 'package:bmi_calculator/presentation/body_mass_index_page/cubit/body_mass_index_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CalculateBmiButtonNavigation extends StatelessWidget {
  const CalculateBmiButtonNavigation({super.key});

  @override
  Widget build(BuildContext context) {
    return FilledButton(
      style: FilledButton.styleFrom(shape: RoundedRectangleBorder()),
      onPressed: () => {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => BlocProvider.value(
              value: context.read<BodyMassIndexCubit>(),
              child: ResultPage(),
            ),
          ),
        ),
      },
      child: Padding(
        padding: EdgeInsetsGeometry.all(16.0),
        child: Text(
          "CALCULATE YOUR BMI",
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.normal),
        ),
      ),
    );
  }
}
