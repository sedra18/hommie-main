import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hommie/bindings/bindings.dart';
import 'package:hommie/features/renter/views/home.dart';
import 'package:hommie/features/auth/views/startupscreen.dart';
import 'package:hommie/features/auth/views/welcomescreen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});
  @override
  State<MyApp> createState() => _Myapp();
}

class _Myapp extends State<MyApp> {
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: 'home',
      initialBinding: Binding(),
      routes: {
        '/': (context) => StartupScreen(),
        "home": (context) => Home(),
        "welcome": (context) => WelcomeScreen(),
      },
    );
  }
}
