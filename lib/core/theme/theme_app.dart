import 'package:flutter/material.dart';
import 'package:todo/core/resourses/app_colors.dart';
import 'package:todo/core/resourses/font_wights.dart';

class AppTheme {
  // Light Theme
  static ThemeData lightTheme = ThemeData(
    scaffoldBackgroundColor: AppColors.background,
    useMaterial3: false,
    colorScheme: ColorScheme.fromSeed(
      seedColor: AppColors.lightPrimary,
      primary: AppColors.lightPrimary,
      secondary: AppColors.secondaryColor,
      onPrimaryContainer: AppColors.lightPrimary,
      onSecondary: Colors.white,
      inversePrimary: AppColors.whiteColor,
      onSurface: AppColors.blackColor,
    ),

    floatingActionButtonTheme: FloatingActionButtonThemeData(
      backgroundColor: Colors.blue,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadiusGeometry.circular(50),
        side: BorderSide(color: Colors.white, width: 4),
      ),
    ),
    bottomNavigationBarTheme: BottomNavigationBarThemeData(
      selectedItemColor: AppColors.lightPrimary,
      unselectedItemColor: Colors.grey,
      backgroundColor: Colors.transparent,
      elevation: 0,
      selectedIconTheme: IconThemeData(size: 30),
      unselectedIconTheme: IconThemeData(size: 30),
    ),

    iconTheme: IconThemeData(color: AppColors.lightPrimary),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(backgroundColor: AppColors.lightPrimary),
    ),
    appBarTheme: AppBarTheme(
      titleSpacing: 50,
      toolbarHeight: 150,
      backgroundColor: AppColors.lightPrimary,
      titleTextStyle: TextStyle(
        fontFamily: 'Poppins',
        fontWeight: FontWeights.bold,
        fontSize: 22,
        color: Colors.white,
      ),
    ),

    // text Theme light
    textTheme: TextTheme(
      titleLarge: TextStyle(
        color: Colors.black,
        fontSize: 14,
        fontWeight: FontWeights.bold,
      ),
      headlineMedium: TextStyle(
        fontFamily: 'Inter',
        color: AppColors.lightPrimary,
        fontSize: 14,
        fontWeight: FontWeights.regular,
      ),

      headlineLarge: TextStyle(
        fontFamily: 'Inter',
        color: AppColors.lightPrimary,
        fontSize: 25,
        fontWeight: FontWeights.regular,
      ),
      headlineSmall: TextStyle(
        fontFamily: 'Inter',
        color: Colors.black,
        fontSize: 20,
        fontWeight: FontWeights.regular,
      ),

      bodyLarge: TextStyle(
        fontFamily: 'Poppins',
        fontWeight: FontWeights.bold,
        fontSize: 18,
        color: AppColors.lightPrimary,
      ),
      bodySmall: TextStyle(
        fontFamily: 'Roboto',
        fontWeight: FontWeights.regular,
        fontSize: 12,
        color: AppColors.textGrey,
      ),

      titleMedium: TextStyle(
        fontFamily: 'Poppins',
        fontSize: 18,
        fontWeight: FontWeights.medium,
        color: AppColors.whiteColor
      ),
      displayMedium: TextStyle(
          fontFamily: 'Poppins',
          fontSize: 18,
          fontWeight: FontWeights.regular,
          color: AppColors.whiteColor
      ),
      displaySmall:  TextStyle(
          fontFamily: 'Roboto',
          fontSize: 14,
          fontWeight: FontWeights.regular,
          color: AppColors.lightPrimary
      ),
      labelMedium: TextStyle(
          fontFamily: 'Roboto',
          fontSize: 14,
          fontWeight: FontWeights.medium,
          color: AppColors.blackColor
      ),
    ),

  );

  // Dark Theme
  static ThemeData darkTheme = ThemeData(
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(backgroundColor: AppColors.lightPrimary),
    ),
    scaffoldBackgroundColor: AppColors.darkPrimary,
    colorScheme: ColorScheme.fromSeed(
      seedColor: AppColors.darkPrimary,
      primary: AppColors.darkPrimary,
      secondary: AppColors.secondaryColor,
      onPrimaryContainer: AppColors.lightPrimary,
      onSecondary: Colors.black,
      inversePrimary: AppColors.blackColor,
      onSurface: AppColors.whiteColor,
    ),
    useMaterial3: false,
    floatingActionButtonTheme: FloatingActionButtonThemeData(
      backgroundColor: Colors.blue,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadiusGeometry.circular(50),
        side: BorderSide(color: Colors.black, width: 4),
      ),
    ),
    appBarTheme: AppBarTheme(
      titleSpacing: 50,
      toolbarHeight: 150,
      backgroundColor: Colors.blue,
      titleTextStyle: TextStyle(
        fontFamily: 'Poppins',
        fontWeight: FontWeights.bold,
        fontSize: 22,
        color: Colors.black,
      ),
    ),
    bottomNavigationBarTheme: BottomNavigationBarThemeData(
      selectedItemColor: AppColors.lightPrimary,
      unselectedItemColor: Colors.white,
      backgroundColor: Colors.transparent,
      elevation: 0,
      selectedIconTheme: IconThemeData(size: 30),
      unselectedIconTheme: IconThemeData(size: 30),
    ),
    iconTheme: IconThemeData(color: AppColors.lightPrimary),

    textTheme: TextTheme(
      titleLarge: TextStyle(
        fontFamily: 'Poppins',
        color: Colors.white,
        fontSize: 14,
        fontWeight: FontWeights.bold,
      ),
      headlineMedium: TextStyle(
        fontFamily: 'Inter',
        color: AppColors.lightPrimary,
        fontSize: 14,
        fontWeight: FontWeights.regular,
      ),
      headlineLarge: TextStyle(
        fontFamily: 'Inter',
        color: AppColors.lightPrimary,
        fontSize: 25,
        fontWeight: FontWeights.regular,
      ),
      headlineSmall: TextStyle(
        fontFamily: 'Inter',
        color: Colors.white,
        fontSize: 20,
        fontWeight: FontWeights.regular,
      ),

      bodyLarge: TextStyle(
        fontFamily: 'Poppins',
        fontWeight: FontWeights.bold,
        fontSize: 18,
        color: AppColors.lightPrimary,
      ),
      bodySmall: TextStyle(
        fontFamily: 'Roboto',
        fontWeight: FontWeights.regular,
        fontSize: 12,
        color: AppColors.whiteColor,
      ),




    ),
  );
}
