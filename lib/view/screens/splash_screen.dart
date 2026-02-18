import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';

import '../../constants/app_colors.dart';
import '../../controller/splash_controller.dart';
import '../../main.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Determine typical colors logic
    final bool isLight = themeMode == "light" || themeMode == "custom";
    const Color primaryBlue = Color(0xFF15449C);
    final Color textColor = isLight ? primaryBlue : Colors.white;
    final Color secondaryText = isLight ? Colors.grey.shade600 : Colors.grey.shade400;

    return GetBuilder<SplashController>(
      init: SplashController(),
      builder: (controller) {
        return Scaffold(
          backgroundColor: isLight ? Colors.white : Colors.black,
          body: Container(
            decoration: isLight
                ? const BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Colors.white,
                        Color(0xFFE0E7FF),
                      ],
                    ),
                  )
                : null,
            child: Center(
              child: AnimationLimiter(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: AnimationConfiguration.toStaggeredList(
                    duration: const Duration(milliseconds: 1000),
                    childAnimationBuilder: (widget) => SlideAnimation(
                      verticalOffset: 50.0,
                      child: FadeInAnimation(
                        child: widget,
                      ),
                    ),
                    children: [
                      // Logo
                      Image.asset(
                        'assets/identity1234.png',
                        width: 250,
                        height: 250,
                        fit: BoxFit.contain,
                        color: themeMode ==  "light" ? AppColors.blockedColor : AppColors.white,
                      ),
                      
                      const SizedBox(height: 5),
                      
                      // Title
                      Text(
                        "قوة السيف الأجرب",
                        style: TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                          color: textColor,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      
                      const SizedBox(height: 5),
                      
                      // Subtitle "System Name"
                      Text(
                        "نظام الاجهزة",
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w500,
                          color: secondaryText,
                        ),
                        textAlign: TextAlign.center,
                      ),

                      const SizedBox(height: 50),
                      
                      // Optional: Loading indicator or just static. 
                      // Simple is better for "Amazing".
                    ],
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
