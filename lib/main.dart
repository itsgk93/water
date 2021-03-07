import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:water/screens/home/index.dart';
// import 'package:water/screens/login_screen.dart';
import 'package:water/core/router.dart';
import 'package:water/screens/login/login_screen.dart';
// import 'package:water/screens/login_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final prefs = await SharedPreferences.getInstance();
  final phone = prefs.getString('phone') ?? '';

  runApp(MyApp(phone));
}

class MyApp extends StatelessWidget {
  final phone;
  MyApp(this.phone);

  @override
  Widget build(BuildContext context) {
    // print(phone);
    return MaterialApp(
      title: 'Flutter Login UI',
      debugShowCheckedModeBanner: false,
      // home: phone != null ? Home() : LoginScreen(),
      home: LoginScreen(),
      initialRoute: '/',
      onGenerateRoute: WaterRouter.generateRoute,
    );
  }
}
