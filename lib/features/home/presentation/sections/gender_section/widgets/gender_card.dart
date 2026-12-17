import 'package:flutter/material.dart';
import 'package:flutter_fundmentals2/core/enums/gender.dart';
import 'package:flutter_fundmentals2/core/utils/colors_manager.dart';
import 'package:flutter_fundmentals2/core/utils/style_manager.dart';

class GenderCard extends StatelessWidget {
  final Gender gender;
  final bool isPressed;
  final Function() onTap;
  const GenderCard({
    super.key,
    required this.gender,
    this.isPressed = false,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 30),
          margin: const EdgeInsets.symmetric(horizontal: 5),
          decoration: BoxDecoration(
            color: isPressed
                ? ColorManager.lightGrayPressedColor
                : ColorManager.lightGrayColor,
            borderRadius: BorderRadius.circular(30),
          ),
          child: Column(
            children: [
              Expanded(
                child: Icon(
                  gender == Gender.male ? Icons.male : Icons.female,
                  size: 120,
                  color: Colors.white,
                ),
              ),
              Text(
                gender == Gender.male ? 'Male' : 'Female',
                style: TextStyleManager.gray20Regular,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
