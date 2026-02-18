import 'package:flutter/material.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import 'package:get/get.dart';
import '../../constants/app_colors.dart';
import '../../main.dart';
import 'ExitCompaniesDevices.dart';
import 'entry_companies_devices.dart';

class CompanyDevices extends StatelessWidget {
   CompanyDevices({super.key});

  final AppColors appColors = AppColors();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: appColors.bgColor,
      appBar: AppBar(
        backgroundColor: appColors.cardBg,
        elevation: 0,
        leading: InkWell(
          onTap: () => Get.back(),
          child: Icon(
            Icons.arrow_back_ios_new,
            color: themeMode == "light"
                ? const Color(0xFF15449C)
                : AppColors.white,
            size: Get.width < 600 ? 20 : 30,
          ),
        ),
        title: Text( "Company Devices".tr,
          style: TextStyle(
            color: themeMode == "light"
                ? const Color(0xFF15449C)
                : AppColors.white,
            fontWeight: FontWeight.bold,
            fontSize: Get.width < 600 ? 20 : 25,
          ),
        ),
        centerTitle: true,
      ),
      body:  LayoutBuilder(
        builder: (context, constraints) {
          final double maxWidth = constraints.maxWidth;
          final double topCardWidth = maxWidth * 0.7;
          return AnimationLimiter(
            child: SingleChildScrollView(
              child: Column(
                children: AnimationConfiguration.toStaggeredList(
                  duration: const Duration(milliseconds: 600),
                  childAnimationBuilder: (widget) => SlideAnimation(
                    verticalOffset: 30.0,
                    child: FadeInAnimation(child: widget),
                  ),
                  children: [
                    SizedBox(height: Get.width < 600 ? 50 : 80),
                    Wrap(
                      spacing: 16,
                      runSpacing: 16,
                      alignment: WrapAlignment.center,
                      children: [
                        Center(
                          child: SizedBox(
                            width: topCardWidth > 280 ? 400 : topCardWidth,
                            child:_buildFormalServiceCard(
                              context,
                              title: "Entry".tr,
                              image: Image.asset("assets/entry.png", color: themeMode == "light" ? const Color(0xFF065F46) : AppColors.white, width: Get.width < 600 ?  80 : 200, height: Get.width < 600 ?  80 : 200),
                              color: themeMode == "light" ? const Color(0xFF059669) : AppColors.white,
                              onTap: () => Get.to(() => const EntryCompaniesDevices()),
                              isLight: appColors.isLight,
                              cardBg: appColors.cardBg,
                              borderColor: appColors.borderColor,
                              height: Get.width < 600 ? 200 : 400,
                            ),
                          ),
                        ),
                        Center(
                          child: SizedBox(
                            width: topCardWidth > 280 ? 400 : topCardWidth,
                            child: _buildFormalServiceCard(
                              context,
                              title: "Exit".tr,
                              image: Image.asset("assets/exit.png", color: themeMode == "light" ? const Color(0xFF991B1B) : AppColors.white, width: Get.width < 600 ?  80 : 200, height: Get.width < 600 ?  80 : 200),
                              color: themeMode == "light" ? const Color(0xFFDC2626) : AppColors.white,
                              onTap: () => Get.to(() => const ExitCompaniesDevices()),
                              isLight: appColors.isLight,
                              cardBg: appColors.cardBg,
                              borderColor: appColors.borderColor,
                              height: Get.width < 600 ? 200 : 400,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          );
        },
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
           BoxShadow(
             color: isLight ? Colors.black.withValues(alpha: 0.08) : Colors.black.withValues(alpha: 0.5),
             blurRadius: 24,
             spreadRadius: -2,
             offset: const Offset(0, 12),
           ),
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
                     fontSize: Get.width < 600 ? 16 : 24 ,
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
