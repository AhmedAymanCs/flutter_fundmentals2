import 'package:flutter/material.dart';
import 'package:flutter_fundmentals2/core/enums/gender.dart';
import 'package:flutter_fundmentals2/core/utils/size_manager.dart';
import 'package:flutter_fundmentals2/features/home/presentation/sections/gender_section/widgets/gender_card.dart';

class GenderSection extends StatefulWidget {
  final Gender gender;
  final ValueChanged<Gender> onChanged;

  const GenderSection({
    super.key,
    required this.gender,
    required this.onChanged,
  });

  @override
  State<GenderSection> createState() => _GenderSectionState();
}

class _GenderSectionState extends State<GenderSection> {
  late Gender selectedGender;

  @override
  void initState() {
    super.initState();
    selectedGender = widget.gender;
  }

  void _select(Gender gender) {
    selectedGender = gender;
    widget.onChanged(gender);
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: PixelSize.s170h,
      child: Row(
        children: [
          GenderCard(
            gender: Gender.male,
            isPressed: selectedGender == Gender.male,
            onTap: () => _select(Gender.male),
          ),
          GenderCard(
            gender: Gender.female,
            isPressed: selectedGender == Gender.female,
            onTap: () => _select(Gender.female),
          ),
        ],
      ),
    );
  }
}
