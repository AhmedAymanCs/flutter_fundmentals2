import 'package:flutter/material.dart';
import 'package:flutter_fundmentals2/core/utils/colors_manager.dart';
import 'package:flutter_fundmentals2/core/utils/style_manager.dart';
import 'package:flutter_fundmentals2/core/widgets/main_button.dart';
import 'package:flutter_fundmentals2/features/home/data/models/bmi_data_model.dart';
import 'package:flutter_fundmentals2/features/result/logic/result_controller.dart';

class ResultScreen extends StatelessWidget {
  final BmiDataModel data;
  const ResultScreen({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    final ResultController controller = ResultController();
    return Scaffold(
      appBar: AppBarStylesManger.primaryAppBar,
      body: Padding(
        padding: const EdgeInsets.all(15.0),
        child: Column(
          crossAxisAlignment: .start,
          children: [
            Text('Your Result', style: TextStyleManager.white40Bold),
            Expanded(
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(30),
                  color: ColorManager.lightGrayPressedColor,
                ),
                child: Column(
                  children: [
                    Text(
                      data.bmiStatus.label,
                      style: TextStyleManager.white30Bold.copyWith(
                        color: controller.selectColorDependedOnStatus(
                          data.bmiStatus,
                        ),
                      ),
                    ),
                    Text(
                      data.bmi.toStringAsFixed(1),
                      style: TextStyleManager.white30Bold.copyWith(
                        color: controller.selectColorDependedOnStatus(
                          data.bmiStatus,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            MainButton(
              onTap: () => controller.reCalculate(context),
              title: 'Re-calculate',
            ),
          ],
        ),
      ),
    );
  }
}
