import 'package:flutter/material.dart';
import 'package:flutter_fundmentals2/core/utils/colors_manager.dart';
import 'package:flutter_fundmentals2/core/utils/style_manager.dart';
import 'package:flutter_fundmentals2/core/widgets/main_button.dart';
import 'package:flutter_fundmentals2/features/home/data/models/bmi_data_model.dart';

class ResultScreen extends StatelessWidget {
  final BmiDataModel data;
  const ResultScreen({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBarStylesManger.primaryAppBar,
      body: Padding(
        padding: const EdgeInsets.all(10.0),
        child: Column(
          crossAxisAlignment: .start,
          children: [
            Text('Your Result', style: TextStyleManager.white40Bold),
            Expanded(
              child: Container(
                margin: EdgeInsets.all(30),
                padding: EdgeInsets.all(30),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(30),
                  color: ColorManager.lightGrayPressedColor,
                ),
                child: Column(
                  children: [
                    Center(
                      child: Text(
                        data.bmiStatus.label,
                        style: TextStyleManager.white30Bold.copyWith(
                          color: data.bmiStatus.color,
                        ),
                      ),
                    ),
                    Text(
                      data.bmi.toStringAsFixed(1),
                      style: TextStyleManager.white30Bold,
                    ),
                    const SizedBox(height: 60),
                    Text(
                      data.bmiStatus.advice,
                      style: TextStyleManager.gray20Regular,
                    ),
                  ],
                ),
              ),
            ),
            MainButton(
              onTap: () {
                Navigator.pop(context);
              },
              title: 'Re-calculate',
            ),
          ],
        ),
      ),
    );
  }
}
