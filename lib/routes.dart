import 'package:flutter/material.dart';
import 'package:times_app/screens/home/home_screen.dart';
import 'package:times_app/screens/select/select_screen.dart';

class Routes {
  static const String home = '/';
  static const String select = '/select';

  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case home:
        return MaterialPageRoute(builder: (_) => const HomeScreen());
      case select:
        return MaterialPageRoute(builder: (_) => const SelectScreen());
      default:
        return MaterialPageRoute(
          builder:
              (_) => Scaffold(
                body: Center(
                  child: Text('Rota não encontrada para ${settings.name}'),
                ),
              ),
        );
    }
  }
}
