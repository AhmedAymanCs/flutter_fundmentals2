import 'dart:math';
import 'package:flutter/foundation.dart';
import 'package:flutter_fundmentals2/core/enums/bmi_status.dart';
import 'package:flutter_fundmentals2/core/enums/gender.dart';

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
}
