import 'package:flutter/material.dart';
import 'package:water/screens/home/index.dart';
import 'package:water/screens/login/login_screen.dart';
import 'package:water/screens/login/otp.dart';
import 'package:water/screens/address/address.dart';
import 'package:water/screens/products/products.dart';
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
      case 'address':
        return MaterialPageRoute(
          builder: (_) => Address(),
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
