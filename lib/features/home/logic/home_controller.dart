import 'dart:math';
import 'package:flutter/widgets.dart';
import 'package:flutter_fundmentals2/core/enums/bmi_status.dart';
import 'package:flutter_fundmentals2/core/enums/gender.dart';
import 'package:flutter_fundmentals2/core/router/routes.dart';
import 'package:flutter_fundmentals2/features/home/data/models/bmi_data_model.dart';

class HomeController {
  double height = 150;
  int weight = 60;
  int age = 26;
  Gender gender = Gender.male;

  void setHeight(double value) {
    height = value;
  }

  void setWeight(int value) {
    weight = value;
  }

  void setAge(int value) {
    age = value;
  }

  void setGender(Gender value) {
    gender = value;
  }

  double get bmi => weight / pow(height / 100, 2);

  BmiStatus get bmiStatus => BmiStatus.fromBmi(bmi);
  BmiDataModel getInfo() {
    return BmiDataModel(
      age: age,
      weight: weight,
      height: height,
      gender: gender,
      bmiStatus: bmiStatus,
      bmi: bmi,
    );
  }

  void navToResultWithData(BuildContext context) {
    Navigator.pushNamed(context, Routes.result, arguments: getInfo());
  }
}
