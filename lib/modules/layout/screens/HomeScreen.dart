import 'package:flutter/material.dart';
import 'package:sesion_nine_eslamy/core/App_Data/app_data.dart';
import 'package:sesion_nine_eslamy/core/themes/AppColors.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        image: DecorationImage(
          image: AssetImage("assets/images/Background.png"),
        ),
      ),
      child: SafeArea(
        child: Column(
          children: [
            Center(
              child: Image.asset("assets/images/Group 31.png", width: 300),
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: TextField(
                decoration: InputDecoration(
                  prefixIcon: Image.asset(
                    "assets/icons/Vector.png",
                    color: Appcolors.gold,
                  ),
                  hintText: "SuraName",
                  hintStyle: TextStyle(
                    color: Appcolors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide(color: Appcolors.gold),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide(color: Appcolors.gold),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide(color: Appcolors.gold),
                  ),
                ),
              ),
            ),

            Expanded(
              child: ListView.separated(
                padding: EdgeInsets.all(16),
                separatorBuilder: (context, index) {
                  return Divider(height: 20, indent: 60, endIndent: 60);
                },
                itemCount: 114,
                itemBuilder: (context, index) {
                  return Row(
                    children: [
                      Stack(
                        alignment: Alignment.center,
                        children: [
                          Image.asset(
                            "assets/images/img_sur_number_frame.png",
                            width: 52,
                          ),
                          Text(
                            (index + 1).toString(),
                            style: TextStyle(
                              color: Appcolors.white,
                              fontSize: 14,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(width: 8),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,

                        spacing: 10,
                        children: [
                          Text(
                            AppData.Nameen[index],
                            style: TextStyle(
                              color: Appcolors.white,
                              fontSize: 20,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          Text(
                            AppData.verses[index] + " Verses",
                            style: TextStyle(
                              color: Appcolors.white,
                              fontSize: 14,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ],
                      ),
                      Expanded(
                        child: Text(
                          AppData.Namear[index],
                          textAlign: TextAlign.right,
                          style: TextStyle(
                            color: Appcolors.white,
                            fontSize: 20,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ],
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
