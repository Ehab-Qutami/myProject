import 'package:flutter/material.dart';

import '../main.dart';

// Flutter Hex Opacity Values
// 100% — FF
// 95% — F2
// 90% — E6
// 85% — D9
// 80% — CC
// 75% — BF
// 70% — B3
// 65% — A6
// 60% — 99
// 55% — 8C
// 50% — 80
// 45% — 73
// 40% — 66
// 35% — 59
// 30% — 4D
// 25% — 40
// 20% — 33
// 15% — 26
// 10% — 1A
// 5% — 0D
// 0% — 00

class AppColors {
  static const buttonBlue = Color(0xFF1E40AF);
  static const primaryColor =  Color(0xFF1E40AF);
  static const accentColor =  Color(0xFFEFF6FF);
  static const mainColor =  Color(0xFF1F2A8A);
  static const cyan = Color(0xFF2C7D7E);
  static const greenColor =  Color(0xFF0F4C45);
  static const containerColor = Color(0xffF5F5F5);
  static const customWhite = Color(0xFFCDCDCD);
  static const customGray = Color(0xffa3a6aa);
  static const shadow = Color(0xFF53C2C4);
  static const blue = Color(0xFF1A3566);
  static const white = Color(0xFFF9F9F9);
  static const red = Color(0xFF991B1B);
  static const orange = Color(0xffFFCEC2);
  static const yellow = Color(0xFFFFD500);
  static const gary = Color(0xFF6F6F6F);
  static const gray = Color(0xFFE2E2E2);
  static const border = Color(0xFF919EAC);
  static const profileBox1 = Color(0xFFFFECDD);
  static const profileBox2 = Color(0xFFFEF2F0);
  static const profileBox3 = Color(0xFFEBECEF);
  static const textColor = Color(0xff454545);
  static const canvasColor = Color(0xffE4E4E4);
  static const dividerColor = Color(0xffE4E4E4);
  static const appBarColor = Color(0xffFFFFFF);
  static  Color iconColor = themeMode == "light"? Colors.black54:Colors.white;
  static const darkBackgroundColor = Color(0xff1A1A1A);
  static const darkContainerColor = Color(0xff454545);
  static  Color paragraphColor = themeMode == "light"? Colors.black54:Colors.white54;
  static const activeColor =  Color(0xFF065F46);
  static const notActiveColor = Color(0xFFEF5350);
  static const underProcessColor =  Color(0xfffcc602);
  static const rejectedColor =  Color(0xffbbbbbb);
  static const blockedColor =  Color(0xff242423);
  static const reviewColor =  Color(0xffff00c1);
  static const underProcessColorNew =  Color(0xFFDCBD1A);
  static const underProcessColorRenew =  Color(0xFFDCBD1A);
  final bool isLight = themeMode == "light" || themeMode == "custom";

  // Formal Palette
  static const Color primaryNavy = Color(0xFF134184);
  late final Color bgColor = isLight ? const Color(0xFFF8FAFC) : const Color(0xff121212);
  late final Color headerColor = isLight ? Colors.white : const Color(0xff1E1E1E);
  late final Color textColors = isLight ? const Color(0xFF1E293B) : Colors.white;
  late final Color textColorLogin = isLight ? primaryBlue : Colors.white;
  late final Color subTextColor = isLight ? const Color(0xFF64748B) : Colors.white60;
  late final Color cardBg = isLight ? Colors.white : const Color(0xff2D2D2D);
  late final Color borderColor = isLight ? const Color(0xFFE2E8F0) : Colors.white.withValues(alpha: 0.05);

  static const Color primaryBlue = Color(0xFF15449C);
  static const Color softBg = Color(0xFFF1F5F9);
  late final Color subtitleColor =
  isLight ? Colors.grey.shade600 : Colors.grey.shade400;
  late final Color inputFill =
  isLight ? const Color(0xFFF8FAFC) : const Color(0xFF3A3A3A);
  final Color inputIconColor = Colors.grey.shade500;
  static BoxShadow boxShadow1 =   BoxShadow(

    color: Colors.grey[300]!,
    offset: const Offset(10, 10),
    blurRadius: 5,
    spreadRadius: 1,
  );
  static BoxShadow boxShadow2 =   const BoxShadow(

      color: Colors.white,
      offset: Offset(-4, -4),
      blurRadius: 5,
      spreadRadius: 1);




}