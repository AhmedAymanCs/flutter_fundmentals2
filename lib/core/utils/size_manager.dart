import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class PixelSize {
  PixelSize._();

  // ===== Width =====
  static double get s4w => 4.w;
  static double get s5w => 5.w;
  static double get s8w => 8.w;
  static double get s10w => 10.w;
  static double get s12w => 12.w;
  static double get s16w => 16.w;
  static double get s17w => 17.w;
  static double get s20w => 20.w;
  static double get s24w => 24.w;
  static double get s25w => 25.w;
  static double get s32w => 32.w;
  static double get s35w => 35.w;
  static double get s40w => 40.w;
  static double get s50w => 50.w;
  static double get s60w => 60.w;
  static double get s65w => 65.w;
  static double get s70w => 70.w;
  static double get s80w => 80.w;
  static double get s105w => 105.w;

  // ===== Height =====
  static double get s4h => 4.h;
  static double get s5h => 5.h;
  static double get s7h => 7.h;
  static double get s8h => 8.h;
  static double get s10h => 10.h;
  static double get s12h => 12.h;
  static double get s14h => 14.h;
  static double get s16h => 16.h;
  static double get s20h => 20.h;
  static double get s24h => 24.h;
  static double get s32h => 32.h;
  static double get s35h => 35.h;
  static double get s40h => 40.h;
  static double get s50h => 50.h;
  static double get s65h => 65.h;
  static double get s70h => 70.h;
  static double get s80h => 80.h;
  static double get s170h => 170.h;
  static double get s350h => 350.h;
}

class AppPadding {
  AppPadding._();

  static EdgeInsets get all4 => EdgeInsets.all(4.r);
  static EdgeInsets get all8 => EdgeInsets.all(8.r);
  static EdgeInsets get all12 => EdgeInsets.all(12.r);
  static EdgeInsets get all16 => EdgeInsets.all(16.r);
  static EdgeInsets get all20 => EdgeInsets.all(20.r);
  static EdgeInsets get all24 => EdgeInsets.all(24.r);

  static EdgeInsets get h8 => EdgeInsets.symmetric(horizontal: 8.w);
  static EdgeInsets get h12 => EdgeInsets.symmetric(horizontal: 12.w);
  static EdgeInsets get h16 => EdgeInsets.symmetric(horizontal: 16.w);
  static EdgeInsets get h20 => EdgeInsets.symmetric(horizontal: 20.w);
  static EdgeInsets get h24 => EdgeInsets.symmetric(horizontal: 24.w);

  static EdgeInsets get v8 => EdgeInsets.symmetric(vertical: 8.h);
  static EdgeInsets get v12 => EdgeInsets.symmetric(vertical: 12.h);
  static EdgeInsets get v16 => EdgeInsets.symmetric(vertical: 16.h);
  static EdgeInsets get v20 => EdgeInsets.symmetric(vertical: 20.h);
  static EdgeInsets get v24 => EdgeInsets.symmetric(vertical: 24.h);

  static EdgeInsets get screen =>
      EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h);
}

class Gap {
  Gap._();

  static SizedBox get h4 => SizedBox(height: 4.h);
  static SizedBox get h8 => SizedBox(height: 8.h);
  static SizedBox get h12 => SizedBox(height: 12.h);
  static SizedBox get h16 => SizedBox(height: 16.h);
  static SizedBox get h20 => SizedBox(height: 20.h);
  static SizedBox get h24 => SizedBox(height: 24.h);
  static SizedBox get h32 => SizedBox(height: 32.h);

  static SizedBox get w4 => SizedBox(width: 4.w);
  static SizedBox get w8 => SizedBox(width: 8.w);
  static SizedBox get w12 => SizedBox(width: 12.w);
  static SizedBox get w16 => SizedBox(width: 16.w);
  static SizedBox get w20 => SizedBox(width: 20.w);
  static SizedBox get w24 => SizedBox(width: 24.w);
}

class AppRadius {
  AppRadius._();

  static BorderRadius get r4 => BorderRadius.circular(4.r);
  static BorderRadius get r8 => BorderRadius.circular(8.r);
  static BorderRadius get r12 => BorderRadius.circular(12.r);
  static BorderRadius get r16 => BorderRadius.circular(16.r);
  static BorderRadius get r20 => BorderRadius.circular(20.r);
  static BorderRadius get r24 => BorderRadius.circular(24.r);
  static BorderRadius get full => BorderRadius.circular(999.r);
}

class FontSize {
  FontSize._();

  static double get s10 => 10.sp;
  static double get s12 => 12.sp;
  static double get s14 => 14.sp;
  static double get s16 => 16.sp;
  static double get s18 => 18.sp;
  static double get s20 => 20.sp;
  static double get s24 => 24.sp;
  static double get s32 => 32.sp;
}

class IconSizes {
  IconSizes._();

  static double get small => 16.r;
  static double get medium => 24.r;
  static double get large => 32.r;
}
