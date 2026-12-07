import 'package:flutter/material.dart';
import 'package:sesion_nine_eslamy/modules/splash/screens/splash_screen.dart';

import 'modules/layout/screens/LayoutScreen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: SplashScreen());
  }
}
