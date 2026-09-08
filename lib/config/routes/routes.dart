import 'package:bloc_architecture/config/routes/view.dart';
import 'package:flutter/material.dart';

class Routes {
  static Route<dynamic> generateRoute(RouteSettings settings) {
    // final args = settings.arguments;
    switch (settings.name) {
      case 'splash_screen':
        return MaterialPageRoute(builder: (_) => const SplashScreen());
      case 'home_screen':
        return MaterialPageRoute(builder: (_) => const HomeScreen());
      case 'login_screen':
        return MaterialPageRoute(builder: (_) => const LoginScreen());
      default:
        return MaterialPageRoute(
          builder: (_) {
            return Scaffold(
              body: Center(
                child: Text('No route defined for ${settings.name}'),
              ),
            );
          },
        );
    }
  }
}
