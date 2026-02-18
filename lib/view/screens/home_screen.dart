import 'package:flutter/material.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import 'package:get/get.dart';
import 'package:mtm_new_design/view/screens/company_devices.dart';
import 'package:mtm_new_design/view/screens/splash_screen.dart';
import 'package:page_animation_transition/animations/right_to_left_faded_transition.dart';
import 'package:page_animation_transition/page_animation_transition.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../constants/app_colors.dart';
import '../../controller/home_controller.dart';
import '../../main.dart';
import 'login_screen.dart';
import 'operation_devices.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  
  @override
  Widget build(BuildContext context) {
final AppColors appColors = AppColors();
    return GetBuilder<HomeController>(
      init: HomeController(),
      builder: (controller) {
        return Scaffold(
          backgroundColor: appColors.bgColor,
          body: SafeArea(
            bottom: false,
            child: Column(
              children: [
            Container(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 22),
            decoration: BoxDecoration(
              color: appColors.headerColor,
              borderRadius: const BorderRadius.vertical(
                bottom: Radius.circular(22),
              ),
              border: Border(
                bottom: BorderSide(color: appColors.borderColor, width: 1.5),
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.05),
                  blurRadius: 14,
                  offset: const Offset(0, 6),
                ),
              ],
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _buildHeaderAction(
                  icon: Icons.swap_vert_rounded,
                  color: themeMode == "light" ? AppColors.primaryNavy : AppColors.white,
                  isLight: appColors.isLight,
                  onTap: () {},
                ),

                 Text(
                  "Devices System".tr,
                  style: TextStyle(
                    fontFamily: 'Almarai',
                    fontSize: Get.width < 600 ? 22 : 27,
                    fontWeight: FontWeight.w800,
                    color: themeMode == "light" ? AppColors.primaryNavy : AppColors.white,
                    letterSpacing: -0.5,
                  ),
                ),
                Row(
                  children: [
                    _buildHeaderAction(
                      icon: themeMode == "light"
                          ? Icons.dark_mode_outlined
                          : Icons.light_mode_outlined,
                      color: themeMode == "light" ? AppColors.primaryNavy : AppColors.white,
                      isLight: appColors.isLight,
                      onTap: () async {
                        SharedPreferences shared =
                        await SharedPreferences.getInstance();
                        themeMode = (themeMode == "light") ? "dark" : "light";
                        Get.changeThemeMode(
                          themeMode == "light"
                              ? ThemeMode.light
                              : ThemeMode.dark,
                        );
                        await shared.setString("themeMode", themeMode);
                        Get.offAll(const SplashScreen());
                      },
                    ),
                    const SizedBox(width: 10),
                    _buildHeaderAction(
                      icon: Icons.logout_rounded,
                      color: themeMode == "light" ? AppColors.primaryNavy : AppColors.white,
                      isLight: appColors.isLight,
                      onTap: () {
                        Navigator.of(context).pushReplacement(
                          PageAnimationTransition(
                            page: const LoginScreen(),
                            pageAnimationType:
                            RightToLeftFadedTransition(),
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ],
            ),
          ),

            Expanded(
                  child: SingleChildScrollView(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(height: Get.width < 600 ? 0 : 30,),
                          Row(
                            children: [
                              Container(
                                width: Get.width < 600 ? 5 : 7,
                                height: Get.width < 600 ? 24 : 40,
                                decoration: BoxDecoration(
                                  color: themeMode == "light" ? AppColors.primaryNavy : AppColors.white,
                                  borderRadius: BorderRadius.circular(2),
                                ),
                              ),
                              const SizedBox(width: 12),
                              Text(
                                "Main Page".tr,
                                style: TextStyle(
                                  fontSize: Get.width < 600 ? 20 : 28,
                                  fontWeight: FontWeight.bold,
                                  color: appColors.textColors,
                                ),
                              ),
                            ],
                          ),
                           SizedBox(height: Get.width < 600 ? 15 : 40),
                    
                          LayoutBuilder(
                            builder: (context, constraints) {
                              final double maxWidth = constraints.maxWidth;
                              final double topCardWidth = maxWidth * 0.7;
                              return AnimationLimiter(
                                child: Column(
                                  children: AnimationConfiguration.toStaggeredList(
                                    duration: const Duration(milliseconds: 600),
                                    childAnimationBuilder: (widget) => SlideAnimation(
                                      verticalOffset: 30.0,
                                      child: FadeInAnimation(child: widget),
                                    ),
                                    children: [
                                      Center(
                                        child: SizedBox(
                                          width: topCardWidth > 280 ? 400 : topCardWidth,
                                          child: _buildFormalServiceCard(
                                            context,
                                            title: "Operation Device".tr,
                                            image: Image.asset("assets/operation.png", color: themeMode == "light" ? AppColors.primaryNavy : AppColors.white, width: Get.width < 600 ?  85 : 250, height: Get.width < 600 ?  85 : 250),
                                            color: themeMode == "light" ? AppColors.primaryNavy : AppColors.white,
                                            onTap: () => Get.to(() => const OperationDevices()),
                                            isLight: appColors.isLight,
                                            cardBg: appColors.cardBg,
                                            borderColor: appColors.borderColor,
                                            height: Get.width < 600 ? 200 : 400,
                                          ),
                                        ),
                                      ),
                                       SizedBox(height: Get.width < 600 ? 5 : 30),
                                      // Wrap(
                                      //   spacing: 16,
                                      //   runSpacing: 16,
                                      //   alignment: WrapAlignment.center,
                                      //   children: [
                                      //     SizedBox(
                                      //       width: cardSize > 180 ? 300 : cardSize,
                                      //       child: _buildFormalServiceCard(
                                      //         context,
                                      //         title: "Company Devices Entry".tr,
                                      //         image: Image.asset("assets/entry.png", color: themeMode == "light" ? const Color(0xFF065F46) : AppColors.white, width: Get.width < 600 ?  49 : 200, height: Get.width < 600 ?  49 : 200),
                                      //         color: themeMode == "light" ? const Color(0xFF059669) : AppColors.white,
                                      //         onTap: () => Get.to(() => const EntryCompaniesDevices()),
                                      //         isLight: appColors.isLight,
                                      //         cardBg: appColors.cardBg,
                                      //         borderColor: appColors.borderColor,
                                      //         height: Get.width < 600 ? 180 : 340,
                                      //       ),
                                      //     ),
                                      //     SizedBox(
                                      //       width: cardSize > 180 ? 300 : cardSize,
                                      //       child: _buildFormalServiceCard(
                                      //         context,
                                      //         title: "Company Devices Exit".tr,
                                      //         image: Image.asset("assets/exit.png", color: themeMode == "light" ? const Color(0xFF991B1B) : AppColors.white, width: Get.width < 600 ?  49 : 200, height: Get.width < 600 ?  49 : 200),
                                      //         color: themeMode == "light" ? const Color(0xFFDC2626) : AppColors.white,
                                      //         onTap: () => Get.to(() => const ExitCompaniesDevices()),
                                      //         isLight: appColors.isLight,
                                      //         cardBg: appColors.cardBg,
                                      //         borderColor: appColors.borderColor,
                                      //         height: Get.width < 600 ? 180 : 340,
                                      //       ),
                                      //     ),
                                      //   ],
                                      // ),
                                      Center(
                                        child: SizedBox(
                                          width: topCardWidth > 280 ? 400 : topCardWidth,
                                          child: _buildFormalServiceCard(
                                            context,
                                            title: "Company Devices".tr,
                                            image: Image.asset("assets/company-devices.png", color: themeMode == "light" ? AppColors.primaryNavy : AppColors.white, width: Get.width < 600 ?  85 : 250, height: Get.width < 600 ?  85 : 250),
                                            color: themeMode == "light" ? AppColors.primaryNavy : AppColors.white,
                                            onTap: () => Get.to(() =>  CompanyDevices()),
                                            isLight: appColors.isLight,
                                            cardBg: appColors.cardBg,
                                            borderColor: appColors.borderColor,
                                            height: Get.width < 600 ? 200 : 400,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              );
                            },
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildHeaderAction({required IconData icon, required Color color, required bool isLight, required VoidCallback onTap}) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: isLight ? color.withValues(alpha: 0.05) : Colors.white.withValues(alpha: 0.05),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isLight ? color.withValues(alpha: 0.1) : Colors.white.withValues(alpha: 0.1),
          ),
        ),
        child: Icon(icon, color: color, size: 24),
      ),
    );
  }

  Widget _buildFormalServiceCard(
    BuildContext context, {
    required String title,
    required Image image,
    required Color color,
    required VoidCallback onTap,
    required bool isLight,
    required Color cardBg,
    required Color borderColor,
    double? height,
  }) {
    return Container(
      height: height,
      decoration: BoxDecoration(
        color: cardBg,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: borderColor, width: 1.5),
        boxShadow: [
          // Main soft shadow
          BoxShadow(
            color: isLight ? Colors.black.withValues(alpha: 0.08) : Colors.black.withValues(alpha: 0.5),
            blurRadius: 24,
            spreadRadius: -2,
            offset: const Offset(0, 12),
          ),
          // Subtle ambient shadow
          BoxShadow(
            color: isLight ? Colors.black.withValues(alpha: 0.04) : Colors.black.withValues(alpha: 0.2),
            blurRadius: 10,
            spreadRadius: 0,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(20),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Icon - Enterprise Style
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: color.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: image,
                ),
                const SizedBox(height: 18),
                Text(
                  title,
                  textAlign: TextAlign.center,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize:  Get.width < 600 ? 16 : 24,
                    fontWeight: FontWeight.w800,
                    color: isLight ? const Color(0xFF1E293B) : Colors.white,
                    height:  1.2,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}


