import 'package:flutter/material.dart';
import 'package:flutter_fundmentals2/core/utils/colors_manager.dart';
import 'package:flutter_fundmentals2/core/utils/style_manager.dart';

class HeightSection extends StatefulWidget {
  final double height;
  final ValueChanged<double> onChanged;

  const HeightSection({
    super.key,
    required this.height,
    required this.onChanged,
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
      height: 190,
      decoration: BoxDecoration(
        color: ColorManager.lightGrayPressedColor,
        borderRadius: BorderRadius.circular(30),
      ),
      child: Column(
        children: [
          Text("Height", style: TextStyleManager.white30Bold),
          RichText(
            text: TextSpan(
              text: '${_height.toInt()}',
              style: TextStyleManager.white30Bold,
              children: const [
                TextSpan(
                  text: ' cm',
                  style: TextStyle(fontSize: 14, fontWeight: FontWeight.normal),
                ),
              ],
            ),
          ),
          Slider(
            activeColor: ColorManager.secColor,
            min: 100,
            max: 200,
            value: _height,
            onChanged: (value) {
              setState(() => _height = value);
              widget.onChanged(value);
            },
          ),
        ],
      ),
    );
  }
}
