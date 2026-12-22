import 'package:flutter/material.dart';
import 'package:flutter_fundmentals2/core/utils/colors_manager.dart';
import 'package:flutter_fundmentals2/core/utils/font_manager.dart';
import 'package:flutter_fundmentals2/core/utils/size_manager.dart';
import 'package:flutter_fundmentals2/core/utils/style_manager.dart';

class HeightSection extends StatefulWidget {
  final double height;
  final double minValueSlider;
  final double maxValueSlider;
  final ValueChanged<double> onChanged;

  const HeightSection({
    super.key,
    required this.height,
    required this.onChanged,
    this.minValueSlider = 100,
    this.maxValueSlider = 200,
  });

  @override
  State<HeightSection> createState() => _HeightSectionState();
}

class _HeightSectionState extends State<HeightSection> {
  late double _height;

  @override
  void initState() {
    super.initState();
    _height = widget.height;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: AppPadding.v24,
      height: PixelSize.s170h,
      decoration: BoxDecoration(
        color: ColorManager.lightGrayPressedColor,
        borderRadius: AppRadius.r24,
      ),
      child: Column(
        children: [
          Text("Height", style: TextStyleManager.gray20Regular),
          Expanded(
            child: RichText(
              text: TextSpan(
                text: '${_height.toInt()}',
                style: TextStyleManager.white40Bold,
                children: [
                  TextSpan(
                    text: ' cm',
                    style: TextStyle(
                      fontSize: FontSize.s12,
                      fontWeight: FontWeight.normal,
                    ),
                  ),
                ],
              ),
            ),
          ),
          Slider(
            activeColor: ColorManager.secColor,
            min: 100,
            max: 200,
            value: _height,
            onChanged: (value) {
              _height = value;
              widget.onChanged(value);
            },
          ),
        ],
      ),
    );
  }
}
