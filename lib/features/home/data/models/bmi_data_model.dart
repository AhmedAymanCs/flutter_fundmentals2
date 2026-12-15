import 'package:flutter_fundmentals2/core/enums/gender.dart';

class BmiDataModel {
  final int age;
  final int weight;
  final double height;
  final Gender gender;

  BmiDataModel({
    required this.age,
    required this.weight,
    required this.height,
    required this.gender,
  });
}
