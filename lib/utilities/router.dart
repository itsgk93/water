import 'package:flutter/material.dart';
import 'package:water/screens/home.dart';
import 'package:water/screens/login_screen.dart';
import 'package:water/screens/otp.dart';
import 'package:water/screens/products.dart';
import 'package:water/screens/test.dart';
// import 'package:poc/tts.dart';

class WaterRouter {
  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case 'home':
        return MaterialPageRoute(
          builder: (_) => Home(),
        );
      case 'otp':
        return MaterialPageRoute(
          builder: (_) => OTP(),
        );
      case 'login':
        return MaterialPageRoute(
          builder: (_) => LoginScreen(),
        );
      case 'products':
        return MaterialPageRoute(
          builder: (_) => Products(),
        );
        case 'test':
        return MaterialPageRoute(
          builder: (_) => Test(),
        );
      default:
        return MaterialPageRoute(
            builder: (_) => Scaffold(
                  body: Center(
                    child: Text('No route defined for ${settings.name}'),
                  ),
                ));
    }
  }
}
