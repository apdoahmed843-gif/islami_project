import 'package:flutter/material.dart';
import 'package:sesion_nine_eslamy/core/themes/AppColors.dart';

class Screen5 extends StatelessWidget {
  const Screen5({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Appcolors.black,
      padding: const EdgeInsets.symmetric(horizontal: 18),
      child: Column(
        children: [
          const SizedBox(height: 20),
          Center(
            child: Image.asset(
              "assets/images/Group 31.png",
              width: 291,
              fit: BoxFit.contain,
            ),
          ),
          const SizedBox(height: 12),
          Flexible(
            child: Image.asset(
              "assets/images/microfon.png",
              width: 398,
              fit: BoxFit.contain,
            ),
          ),
          const SizedBox(height: 20),
          Text(
            "Holy Quran Radio",
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Appcolors.gold,
              fontWeight: FontWeight.bold,
              fontSize: 18,
            ),
          ),
          const SizedBox(height: 16),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Text(
              "You can listen to the Holy Quran Radio through the application for free and easily",
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Appcolors.gold,
                fontWeight: FontWeight.w500,
                fontSize: 16,
              ),
            ),
          ),
          const SizedBox(height: 16),
        ],
      ),
    );
  }
}
