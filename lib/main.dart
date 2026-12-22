import 'package:flutter/material.dart';
import 'package:flutter_fundmentals2/core/router/app_router.dart';
import 'package:flutter_fundmentals2/core/router/routes.dart';
import 'package:flutter_fundmentals2/core/utils/theme_manager.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(360, 690),
      minTextAdapt: true,
      splitScreenMode: true,
      child: MaterialApp(
        theme: ThemeManager.lightTheme,
        debugShowCheckedModeBanner: false,
        onGenerateRoute: AppRouter.onGenerateRoute,
        initialRoute: Routes.home,
      ),
    );
  }
}
