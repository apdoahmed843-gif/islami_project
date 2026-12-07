import 'package:flutter/material.dart';
import 'package:sesion_nine_eslamy/core/themes/AppColors.dart';

import '../../layout/screens/HomeScreen.dart';
import '../../layout/screens/LayoutScreen.dart';
import 'Screen2.dart';
import 'Screen3.dart';
import 'Screen4.dart';
import 'Screen5.dart';

class LayoutScreens extends StatefulWidget {
  const LayoutScreens({super.key});

  @override
  State<LayoutScreens> createState() => _LayoutScreens();
}

class _LayoutScreens extends State<LayoutScreens> {
  int currentPage = 0;
  final PageController pageController = PageController();
  late final List<Widget> screens;

  @override
  void initState() {
    super.initState();
    screens = [
      _firstPage(),
      const Screen2(),
      const Screen3(),
      const Screen4(),
      const Screen5(),
    ];
  }

  @override
  void dispose() {
    pageController.dispose();
    super.dispose();
  }

  void nextPage() {
    if (currentPage < screens.length - 1) {
      pageController.nextPage(
        duration: const Duration(milliseconds: 350),
        curve: Curves.easeInOut,
      );
    } else {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const Layoutscreen()),
      );
      // الانتقال للشاشة الرئيسية بعد الصفحة الخامسة
      // Navigator.pushReplacementNamed(context, '/home');
    }
  }

  void backPage() {
    if (currentPage > 0) {
      pageController.previousPage(
        duration: const Duration(milliseconds: 350),
        curve: Curves.easeInOut,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Appcolors.black,
      body: SafeArea(
        child: Column(
          children: [
            // الصفحات الـ 5 القابلة للسويب يمين وشمال
            Expanded(
              child: PageView.builder(
                controller: pageController,
                itemCount: screens.length,
                onPageChanged: (index) {
                  setState(() {
                    currentPage = index;
                  });
                },
                itemBuilder: (context, index) => screens[index],
              ),
            ),

            // مؤشر السويب + أزرار Back وNext / Finish على نفس الخط الأفقي بالظبط
            Padding(
              padding: const EdgeInsets.only(
                left: 18,
                right: 18,
                bottom: 18,
                top: 8,
              ),
              child: Stack(
                alignment: Alignment.center,
                children: [
                  // مؤشر النقاط (Dots) في المنتصف
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(screens.length, (index) {
                      final bool isActive = index == currentPage;
                      return AnimatedContainer(
                        duration: const Duration(milliseconds: 250),
                        curve: Curves.easeInOut,
                        margin: const EdgeInsets.symmetric(horizontal: 5),
                        width: isActive ? 30 : 8,
                        height: 8,
                        decoration: BoxDecoration(
                          color: isActive
                              ? Appcolors.gold
                              : Appcolors.gold.withOpacity(0.4),
                          borderRadius: BorderRadius.circular(10),
                        ),
                      );
                    }),
                  ),

                  // زر Back على اليسار (يظهر من الصفحة الثانية وطالع)
                  if (currentPage > 0)
                    Align(
                      alignment: Alignment.centerLeft,
                      child: GestureDetector(
                        onTap: backPage,
                        behavior: HitTestBehavior.opaque,
                        child: Padding(
                          padding: const EdgeInsets.symmetric(vertical: 4),
                          child: Text(
                            "Back",
                            style: TextStyle(
                              color: Appcolors.gold,
                              fontWeight: FontWeight.w700,
                              fontSize: 16,
                            ),
                          ),
                        ),
                      ),
                    ),

                  // زر Next / Finish على اليمين بنفس مستوى المؤشر
                  Align(
                    alignment: Alignment.centerRight,
                    child: GestureDetector(
                      onTap: nextPage,
                      behavior: HitTestBehavior.opaque,
                      child: Padding(
                        padding: const EdgeInsets.symmetric(vertical: 4),
                        child: Text(
                          currentPage == screens.length - 1 ? "Finish" : "Next",
                          style: TextStyle(
                            color: Appcolors.gold,
                            fontWeight: FontWeight.w700,
                            fontSize: 16,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _firstPage() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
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
              "assets/images/Frame 3.png",
              width: 398,
              fit: BoxFit.contain,
            ),
          ),
          const SizedBox(height: 24),
          Text(
            "Welcome To Islmi App",
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Appcolors.gold,
              fontSize: 16,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 16),
        ],
      ),
    );
  }
}
