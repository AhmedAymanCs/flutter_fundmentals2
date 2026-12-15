import 'package:flutter/material.dart';
import 'package:flutter_fundmentals2/core/enums/gender.dart';
import 'package:flutter_fundmentals2/features/home/sections/gender_card.dart';

class GenderSection extends StatefulWidget {
  const GenderSection({super.key});

  @override
  State<GenderSection> createState() => _GenderSectionState();
}

class _GenderSectionState extends State<GenderSection> {
  Gender selectedGender = Gender.male;
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 180,
      child: Row(
        children: [
          GenderCard(
            gender: Gender.male,
            isPressed: selectedGender == Gender.male,
            onTap: () {
              setState(() {
                selectedGender = Gender.male;
              });
            },
          ),
          GenderCard(
            gender: Gender.female,
            isPressed: selectedGender == Gender.female,
            onTap: () {
              setState(() {
                selectedGender = Gender.female;
              });
            },
          ),
        ],
      ),
    );
  }
}
