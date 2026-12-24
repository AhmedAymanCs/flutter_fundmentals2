import 'package:flutter/material.dart';
import 'package:flutter_fundmentals2/core/utils/colors_manager.dart';
import 'package:flutter_fundmentals2/core/utils/size_manager.dart';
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
        padding: AppPadding.all12,
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: .start,
            children: [
              Text('Your Result', style: TextStyleManager.white40Bold),
              Container(
                margin: AppPadding.all24,
                padding: AppPadding.all24,
                decoration: BoxDecoration(
                  borderRadius: AppRadius.r24,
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
                    Gap.h32,
                    Text(
                      data.bmiStatus.advice,
                      style: TextStyleManager.gray20Regular,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: MainButton(
        onTap: () => Navigator.pop(context),
        title: 'Re-Calculate',
      ),
    );
  }
}
