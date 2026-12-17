import 'package:equatable/equatable.dart';
import 'package:flutter_fundmentals2/core/enums/gender.dart';
import 'package:flutter_fundmentals2/features/home/data/models/bmi_data_model.dart';

enum HomeStatus {
  initState,
  changeGender,
  changeHeight,
  changeWeight,
  changeAge,
  calcResult,
}

class HomeState extends Equatable {
  final Gender gender;
  final double height;
  final int weight;
  final int age;
  final HomeStatus status;
  final BmiDataModel? bmiData;

  const HomeState({
    this.gender = Gender.male,
    this.height = 170,
    this.weight = 60,
    this.age = 20,
    this.status = HomeStatus.initState,
    this.bmiData,
  });

  HomeState copyWith({
    Gender? gender,
    double? height,
    int? weight,
    int? age,
    HomeStatus? status,
    BmiDataModel? bmiData,
  }) {
    return HomeState(
      gender: gender ?? this.gender,
      height: height ?? this.height,
      weight: weight ?? this.weight,
      age: age ?? this.age,
      status: status ?? this.status,
      bmiData: bmiData ?? this.bmiData,
    );
  }

  @override
  List<Object?> get props => [gender, height, weight, age, status, bmiData];
}
