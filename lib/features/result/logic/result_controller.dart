import 'package:flutter/material.dart';
import 'package:flutter_fundmentals2/core/enums/bmi_status.dart';
import 'package:flutter_fundmentals2/core/router/routes.dart';

class ResultController {
  Color selectColorDependedOnStatus(BmiStatus status) {
    switch (status) {
      case BmiStatus.underweight:
        return Colors.blue;
      case BmiStatus.normal:
        return Colors.green;
      case BmiStatus.overweight:
        return Colors.orange;
      case BmiStatus.obese:
        return Colors.red;
    }
  }

  void reCalculate(BuildContext context) {
    if (Navigator.canPop(context)) {
      Navigator.pop(context);
    } else {
      Navigator.pushNamedAndRemoveUntil(context, Routes.home, (_) => false);
    }
  } //
}
