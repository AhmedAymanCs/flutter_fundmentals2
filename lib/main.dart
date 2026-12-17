import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_fundmentals2/core/router/app_router.dart';
import 'package:flutter_fundmentals2/core/router/routes.dart';
import 'package:flutter_fundmentals2/core/utils/theme_manager.dart';
import 'package:flutter_fundmentals2/features/home/logic/home_cubit.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => HomeCubit(),
      child: MaterialApp(
        theme: ThemeManager.lightTheme,
        debugShowCheckedModeBanner: false,
        onGenerateRoute: AppRouter.onGenerateRoute,
        initialRoute: Routes.home,
      ),
    );
  }
}
