import 'package:flutter/material.dart';
import 'package:sesion_nine_eslamy/core/themes/AppColors.dart';
import 'package:sesion_nine_eslamy/modules/layout/screens/Hadyth_Screen.dart';
import 'package:sesion_nine_eslamy/modules/layout/screens/HomeScreen.dart';
import 'package:sesion_nine_eslamy/modules/layout/screens/Radio_Screen.dart';
import 'package:sesion_nine_eslamy/modules/layout/screens/Sebha_Screen.dart';
import 'package:sesion_nine_eslamy/modules/layout/screens/Time_Screen.dart';

class Layoutscreen extends StatefulWidget {
  const Layoutscreen({super.key});

  @override
  State<Layoutscreen> createState() => _LayoutscreenState();
}

class _LayoutscreenState extends State<Layoutscreen> {
  int index = 0;
  List<Widget> screens = [
    HomeScreen(),
    HadythScreen(),
    SebhaScreen(),
    RadioScreen(),
    TimeScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: screens[index],
      backgroundColor: Appcolors.black,

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: index,
        onTap: ((value) {
          index = value;
          setState(() {});
        }),
        type: BottomNavigationBarType.fixed,
        backgroundColor: Appcolors.gold,
        selectedItemColor: Appcolors.white,
        showSelectedLabels: true,
        showUnselectedLabels: false,
        items: [
          btnNavItem("Quran", "assets/icons/Vector.png"),
          btnNavItem("Hadith", "assets/icons/ic_hadeth.png"),
          btnNavItem("Sebha", "assets/icons/ic_sebha.png"),
          btnNavItem("Radio", "assets/icons/ic_radio.png"),
          btnNavItem("Time", "assets/icons/ic_time.png"),
        ],
      ),
    );
  }

  BottomNavigationBarItem btnNavItem(String label, String icon) {
    return BottomNavigationBarItem(
      icon: Image.asset(icon, height: 24),
      label: label,
      activeIcon: Container(
        padding: EdgeInsets.symmetric(horizontal: 16, vertical: 6),
        decoration: BoxDecoration(
          color: Appcolors.black.withValues(alpha: 0.6),
          borderRadius: BorderRadiusGeometry.circular(66),
        ),
        child: Image.asset(icon, color: Colors.white, height: 24),
      ),
    );
  }
}
