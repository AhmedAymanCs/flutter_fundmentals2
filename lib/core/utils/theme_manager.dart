import 'package:flutter/material.dart';
import 'package:flutter_fundmentals2/core/utils/colors_manager.dart';

class ThemeManager {
  static final ThemeData lightTheme = ThemeData(
    scaffoldBackgroundColor: ColorManager.primaryColor,
    appBarTheme: AppBarThemeData(backgroundColor: ColorManager.primaryColor),
  );
}
