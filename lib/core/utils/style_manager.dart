import 'package:flutter/material.dart';
import 'package:flutter_fundmentals2/core/utils/colors_manager.dart';
import 'package:flutter_fundmentals2/core/utils/font_manager.dart';

class TextStyleManager {
  static TextStyle _style({
    required double fontSize,
    required Color color,
    FontWeight fontWeight = FontWeightManager.regular,
    double? height,
    double? letterSpacing,
  }) {
    return TextStyle(
      fontSize: fontSize,
      color: color,
      fontWeight: fontWeight,
      height: height,
      letterSpacing: letterSpacing,
    );
  }

  static TextStyle get white30Bold => _style(
    fontSize: FontSize.s30,
    color: Colors.white,
    fontWeight: FontWeightManager.bold,
  );

  static TextStyle get white30SemiBold => _style(
    fontSize: FontSize.s30,
    color: Colors.white,
    fontWeight: FontWeightManager.semiBold,
  );

  static TextStyle get white40Bold => _style(
    fontSize: FontSize.s40,
    color: Colors.white,
    fontWeight: FontWeightManager.bold,
  );

  static TextStyle get gray20Regular => _style(
    fontSize: FontSize.s20,
    color: ColorManager.grayTextColor,
    height: 1.0,
    letterSpacing: 0,
  );
}

class AppBarStylesManger {
  static AppBar get primaryAppBar => AppBar(
    title: Text('Bmi', style: TextStyleManager.white30Bold),
    centerTitle: true,
    automaticallyImplyLeading: false,
    automaticallyImplyActions: false,
    elevation: 5,
    shadowColor: Colors.black,
  );
}
