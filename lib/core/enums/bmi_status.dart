import 'package:flutter/material.dart';

enum BmiStatus {
  underweight(
    label: 'Underweight',
    color: Colors.blue,
    advice: 'Your weight is below normal. Try to eat more nutritious food.',
  ),
  normal(
    label: 'Normal',
    color: Colors.green,
    advice: 'You Have a Normal Body Weight,Good Job.',
  ),
  overweight(
    label: 'Overweight',
    color: Colors.orange,
    advice: 'Your weight is above normal. Try to exercise more regularly.',
  ),
  obese(
    label: 'Obese',
    color: Colors.red,
    advice: 'Consider talking to a doctor about a healthy weight plan.',
  );

  final String label;
  final Color color;
  final String advice;

  const BmiStatus({
    required this.label,
    required this.color,
    required this.advice,
  });

  static BmiStatus fromBmi(double bmi) {
    if (bmi < 18.5) {
      return BmiStatus.underweight;
    } else if (bmi < 25) {
      return BmiStatus.normal;
    } else if (bmi < 30) {
      return BmiStatus.overweight;
    } else {
      return BmiStatus.obese;
    }
  }
}
