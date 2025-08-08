import 'package:bmi_calculator/core/theme/theme.dart';
import 'package:bmi_calculator/presentation/body_mass_index_page/cubit/body_mass_index_cubit.dart';
import 'package:bmi_calculator/presentation/body_mass_index_page/parameters_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: AppTheme.dark,
      home: BlocProvider(
        create: (context) => BodyMassIndexCubit(),
        child: ParametersPage(),
      ),
    );
  }
}
