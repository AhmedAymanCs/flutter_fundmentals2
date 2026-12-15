import 'package:flutter/material.dart';
import 'package:flutter_fundmentals2/core/router/routes.dart';
import 'package:flutter_fundmentals2/features/home/presentation/home_screen.dart';

class AppRouter {
  static Route onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case Routes.home:
        return MaterialPageRoute(builder: (_) => const HomeScreen());
      default:
        return MaterialPageRoute(
          builder: (_) =>
              const Scaffold(body: Center(child: Text('Route not found'))),
        );
    }
  }
}
