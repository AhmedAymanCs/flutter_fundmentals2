import 'package:flutter/material.dart';
import 'package:flutter_fundmentals2/core/utils/style_manager.dart';
import 'package:flutter_fundmentals2/features/home/data/models/bmi_data_model.dart';

class ResultScreen extends StatelessWidget {
  final BmiDataModel data;
  const ResultScreen({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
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
                decoration: BoxDecoration(),
                child: Column(
                  children: [
                    Text(
                      data.bmiStatus.label,
                      style: TextStyleManager.white30Bold.copyWith(
                        color: Colors.deepOrange,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
