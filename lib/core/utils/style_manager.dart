import 'package:flutter/material.dart';
import 'package:flutter_fundmentals2/core/utils/colors_manager.dart';

class TextStyleManager {
  static const TextStyle white30Bold = TextStyle(
    fontSize: 30,
    color: Colors.white,
    fontWeight: FontWeight.bold,
  );
  static const TextStyle white30SemiBold = TextStyle(
    fontSize: 30,
    color: Colors.white,
    fontWeight: FontWeight.w700,
  );
  static const TextStyle white40Bold = TextStyle(
    fontSize: 40,
    color: Colors.white,
    fontWeight: FontWeight.bold,
  );
  static const TextStyle gray20Regular = TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.w400,
    height: 1.0,
    letterSpacing: 0,
    color: ColorManager.grayTextColor,
  );
}

class AppBarStylesManger {
  static final AppBar primaryAppBar = AppBar(
    title: Text('Bmi', style: TextStyleManager.white30Bold),
    centerTitle: true,
    automaticallyImplyLeading: false,
    automaticallyImplyActions: false,
    elevation: 5,
    shadowColor: Colors.black,
  );
}
