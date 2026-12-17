import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_fundmentals2/core/enums/bmi_status.dart';
import 'package:flutter_fundmentals2/core/enums/gender.dart';
import 'package:flutter_fundmentals2/features/home/data/models/bmi_data_model.dart';
import 'package:flutter_fundmentals2/features/home/logic/home_states.dart';

class HomeCubit extends Cubit<HomeState> {
  HomeCubit() : super(const HomeState());

  void setGender(Gender gender) =>
      emit(state.copyWith(gender: gender, status: HomeStatus.changeGender));

  void setHeight(double height) =>
      emit(state.copyWith(height: height, status: HomeStatus.changeHeight));

  void setWeight(int weight) =>
      emit(state.copyWith(weight: weight, status: HomeStatus.changeWeight));

  void setAge(int age) =>
      emit(state.copyWith(age: age, status: HomeStatus.changeAge));

  void calculate() {
    final meters = state.height / 100;
    final bmi = state.weight / (meters * meters);
    // final bmi = state.weight / pow(2, meters);
    //instractor Question <===================

    final data = BmiDataModel(
      age: state.age,
      weight: state.weight,
      height: state.height,
      gender: state.gender,
      bmi: bmi,
      bmiStatus: BmiStatus.fromBmi(bmi),
    );

    emit(state.copyWith(status: HomeStatus.calcResult, bmiData: data));
    // emit(state.copyWith(status: HomeStatus.initState));// instractor Question <===================
  }
}
