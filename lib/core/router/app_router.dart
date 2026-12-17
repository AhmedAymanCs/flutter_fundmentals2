import 'package:flutter/material.dart';
import 'package:flutter_fundmentals2/core/router/routes.dart';
import 'package:flutter_fundmentals2/features/home/data/models/bmi_data_model.dart';
import 'package:flutter_fundmentals2/features/home/presentation/home_screen.dart';
import 'package:flutter_fundmentals2/features/result/presentation/result_screen.dart';

class AppRouter {
  static Route onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case Routes.home:
        return MaterialPageRoute(builder: (_) => HomeScreenBlocProvider());
      case Routes.result:
        final BmiDataModel userData = settings.arguments as BmiDataModel;
        return MaterialPageRoute(builder: (_) => ResultScreen(data: userData));
      default:
        return MaterialPageRoute(
          builder: (_) =>
              const Scaffold(body: Center(child: Text('Route not found'))),
        );
    }
  }
}
