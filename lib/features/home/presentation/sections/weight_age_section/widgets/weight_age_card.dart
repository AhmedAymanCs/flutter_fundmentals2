import 'package:flutter/material.dart';
import 'package:flutter_fundmentals2/core/utils/colors_manager.dart';
import 'package:flutter_fundmentals2/core/utils/size_manager.dart';
import 'package:flutter_fundmentals2/core/utils/style_manager.dart';
import 'package:flutter_fundmentals2/features/home/presentation/sections/weight_age_section/widgets/circle_button.dart';

class WeightAgeCard extends StatefulWidget {
  final String title;
  final int value;
  final ValueChanged<int> onChanged;

  const WeightAgeCard({
    super.key,
    required this.title,
    required this.value,
    required this.onChanged,
  });

  @override
  State<WeightAgeCard> createState() => _WeightAgeCardState();
}

class _WeightAgeCardState extends State<WeightAgeCard> {
  late int _value;

  @override
  void initState() {
    super.initState();
    _value = widget.value;
  }

  void _update(int newValue) {
    _value = newValue;
    widget.onChanged(newValue);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: PixelSize.s170h,
      decoration: BoxDecoration(
        color: ColorManager.lightGrayPressedColor,
        borderRadius: BorderRadius.circular(30),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(widget.title, style: TextStyleManager.gray20Regular),
          Text('$_value', style: TextStyleManager.white30Bold),
          Gap.h12,
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CircleAddAndRemoveButton(
                isAdd: false,
                onPressed: () {
                  if (_value > 1) _update(_value - 1);
                },
              ),
              Gap.w16,
              CircleAddAndRemoveButton(onPressed: () => _update(_value + 1)),
            ],
          ),
        ],
      ),
    );
  }
}
