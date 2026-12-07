/*
import 'package:flutter/material.dart';
import 'package:sesion_nine_eslamy/core/themes/AppColors.dart';
import 'package:sesion_nine_eslamy/modules/layout/screens/LayoutScreen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {

  @override
  void initState() {
    Future.delayed(Duration(seconds: 4),() {
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) {
        return Layoutscreen();
      },));
    },);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Appcolors.black,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(child: Center(child: Image.asset("assets/images/ic_splash.png"),)),
            Padding(
              padding: const EdgeInsets.only(bottom: 20),
              child: Image.asset("assets/images/img_branding.png",width: 244,),
            )
          ],
        ),
      ),
    );
  }
}
 */

import 'package:flutter/material.dart';
import 'package:sesion_nine_eslamy/core/themes/AppColors.dart';

import '../../ScreensOpen/ScreensOpen/Screens1.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();

    Future.delayed(const Duration(seconds: 4), () {
      if (!mounted) return;

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) {
            return LayoutScreens();
          },
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Appcolors.black,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: Center(child: Image.asset("assets/images/ic_splash.png")),
            ),
            Padding(
              padding: const EdgeInsets.only(bottom: 20),
              child: Image.asset("assets/images/img_branding.png", width: 244),
            ),
          ],
        ),
      ),
    );
  }
}
