import 'package:flutter/material.dart';
import 'package:flutter_fundmentals2/core/enums/gender.dart';
import 'package:flutter_fundmentals2/features/home/sections/gender_card.dart';

class GenderSection extends StatefulWidget {
  final Gender gender;
  const GenderSection({super.key, required this.gender});

  @override
  State<GenderSection> createState() => _GenderSectionState();
}

class _GenderSectionState extends State<GenderSection> {
  late Gender selectedGender;
  @override
  void initState() {
    super.initState();
  }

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
