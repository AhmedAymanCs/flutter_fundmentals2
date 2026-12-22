import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_fundmentals2/core/router/routes.dart';
import 'package:flutter_fundmentals2/core/utils/size_manager.dart';
import 'package:flutter_fundmentals2/core/utils/style_manager.dart';
import 'package:flutter_fundmentals2/core/widgets/main_button.dart';
import 'package:flutter_fundmentals2/features/home/logic/home_cubit.dart';
import 'package:flutter_fundmentals2/features/home/logic/home_states.dart';
import 'package:flutter_fundmentals2/features/home/presentation/sections/gender_section/gender_section.dart';
import 'package:flutter_fundmentals2/features/home/presentation/sections/height_section/height_section.dart';
import 'package:flutter_fundmentals2/features/home/presentation/sections/weight_age_section/weight_age_section.dart';

class HomeScreenBlocProvider extends StatelessWidget {
  const HomeScreenBlocProvider({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(create: (context) => HomeCubit(), child: HomeScreen());
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<HomeCubit>();
    return BlocListener<HomeCubit, HomeState>(
      listener: (sontext, state) => state.status == HomeStatus.calcResult
          ? Navigator.pushNamed(
              context,
              Routes.result,
              arguments: state.bmiData,
            )
          : {},
      child: Scaffold(
        appBar: AppBarStylesManger.primaryAppBar,
        body: Padding(
          padding: AppPadding.all12,
          child: Column(
            children: [
              Expanded(
                child: BlocBuilder<HomeCubit, HomeState>(
                  buildWhen: (previous, current) =>
                      previous.gender != current.gender,
                  builder: (context, state) => GenderSection(
                    gender: state.gender,
                    onChanged: cubit.setGender,
                  ),
                ),
              ),
              Gap.h20,
              Expanded(
                child: BlocBuilder<HomeCubit, HomeState>(
                  buildWhen: (previous, current) =>
                      previous.height != current.height,
                  builder: (context, state) => HeightSection(
                    height: state.height,
                    onChanged: cubit.setHeight,
                  ),
                ),
              ),
              Gap.h12,
              Expanded(
                child: BlocBuilder<HomeCubit, HomeState>(
                  buildWhen: (previous, current) =>
                      previous.weight != current.weight ||
                      previous.age != current.age,
                  builder: (context, state) => WeightAndAgeSection(
                    weight: state.weight,
                    age: state.age,
                    onWeightChanged: cubit.setWeight,
                    onAgeChanged: cubit.setAge,
                  ),
                ),
              ),
            ],
          ),
        ),
        bottomNavigationBar: MainButton(
          onTap: () => cubit.calculate(),
          title: 'Calculate',
        ),
      ),
    );
  }
}
