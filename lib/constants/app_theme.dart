import 'package:flutter/material.dart';

import '../main.dart';
import 'app_colors.dart';

class AppTheme {
  static Map<int, Color> colorCodes = {
    50: const Color.fromRGBO(10, 10, 120, .1),
    100: const Color.fromRGBO(10, 10, 120, .2),
    200: const Color.fromRGBO(10, 10, 120, .3),
    300: const Color.fromRGBO(10, 10, 120, .4),
    400: const Color.fromRGBO(10, 10, 120, .5),
    500: const Color.fromRGBO(10, 10, 120, .6),
    600: const Color.fromRGBO(10, 10, 120, .7),
    700: const Color.fromRGBO(10, 10, 120, .8),
    800: const Color.fromRGBO(10, 10, 120, .9),
    900: const Color.fromRGBO(10, 10, 120, 1),
  };
  static MaterialColor customColor = MaterialColor(0xff0A0A78, colorCodes);

  // =================== LIGHT THEME ===================
  static ThemeData lightTheme() {
    return ThemeData(
      scaffoldBackgroundColor: Colors.white,
      fontFamily: appLanguage == "en" ? "BanglaMN" : "Almarai",
      primarySwatch: customColor,
      visualDensity: VisualDensity.adaptivePlatformDensity,
      brightness: Brightness.light,
      primaryColor: AppColors.textColor,
      canvasColor: AppColors.canvasColor,
      hintColor: AppColors.red,
      cardColor: AppColors.containerColor,
      dividerColor: AppColors.dividerColor,
      appBarTheme: AppBarTheme(
        elevation: 0.0,
        backgroundColor: AppColors.appBarColor,
        iconTheme: IconThemeData(
          color: AppColors.iconColor,
        ),
        titleTextStyle: TextStyle(
          color: AppColors.iconColor,
          fontWeight: FontWeight.bold,
          fontSize: 20,
          fontFamily: appLanguage == "en" ? "BanglaMN" : "Almarai",
        ),
        centerTitle: true,
      ),
    );
  }

  // =================== DARK THEME ===================
  static ThemeData darkTheme() {
    return ThemeData(
      scaffoldBackgroundColor: AppColors.darkBackgroundColor,
      fontFamily: appLanguage == "en" ? "BanglaMN" : "Almarai",
      primarySwatch: customColor,
      visualDensity: VisualDensity.adaptivePlatformDensity,
      brightness: Brightness.dark,
      primaryColor: AppColors.appBarColor,
      hintColor: AppColors.red,
      canvasColor: Colors.black,
      cardColor: AppColors.darkContainerColor,
      dividerColor: AppColors.darkContainerColor,
      inputDecorationTheme: const InputDecorationTheme(
        labelStyle:
        TextStyle(color: Colors.white30, fontWeight: FontWeight.w500),
        focusedBorder: UnderlineInputBorder(
          borderSide: BorderSide(
            style: BorderStyle.solid,
            color: AppColors.mainColor,
          ),
        ),
      ),
      appBarTheme: AppBarTheme(
        elevation: 0.0,
        backgroundColor: AppColors.darkBackgroundColor,
        iconTheme: const IconThemeData(
          color: AppColors.appBarColor,
        ),
        titleTextStyle: TextStyle(
          color: AppColors.appBarColor,
          fontWeight: FontWeight.bold,
          fontSize: 20,
          fontFamily: appLanguage == "en" ? "BanglaMN" : "Almarai",
        ),
        centerTitle: true,
      ),
    );
  }

  // =================== CUSTOM THEME ===================
  static ThemeData customTheme() {
    return ThemeData(
      scaffoldBackgroundColor: Colors.white,
      fontFamily: appLanguage == "en" ? "BanglaMN" : "Almarai",
      primarySwatch: Colors.teal,
      visualDensity: VisualDensity.adaptivePlatformDensity,
      brightness: Brightness.light,
      primaryColor: Colors.teal[800],
      canvasColor: Colors.teal[100],
      hintColor: Colors.teal[900],
      cardColor: Colors.teal[200],
      dividerColor: Colors.teal[300],
      appBarTheme: AppBarTheme(
        elevation: 0.0,
        backgroundColor: Colors.teal,
        iconTheme: const IconThemeData(color: Colors.white),
        titleTextStyle: TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.bold,
          fontSize: 20,
          fontFamily: appLanguage == "en" ? "BanglaMN" : "Almarai",
        ),
        centerTitle: true,
      ),
      textTheme: TextTheme(
        bodyLarge: TextStyle(color: Colors.teal[900]),
        bodyMedium: TextStyle(color: Colors.teal[800]),
      ),
      floatingActionButtonTheme: FloatingActionButtonThemeData(
        backgroundColor: Colors.teal[700],
      ),
    );
  }
}
