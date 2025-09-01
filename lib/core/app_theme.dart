import 'package:flutter/material.dart';
import 'package:news_app/core/app_color.dart';

class ThemeManager {
  ThemeData get lightTheme {
    return ThemeData(
        scaffoldBackgroundColor: AppColors.lightBackground,
        appBarTheme: AppBarTheme(
          backgroundColor: AppColors.lightBackground,
          foregroundColor: AppColors.lightFontColor,
          centerTitle: true,
        ),
        textTheme: TextTheme(
          headlineMedium: TextStyle(
              fontSize: 24,
              color: AppColors.lightFontColor,
              fontWeight: FontWeight.w500),
          headlineSmall: TextStyle(
              fontSize: 20,
              color: AppColors.lightFontColor,
              fontWeight: FontWeight.w700),
          titleSmall: TextStyle(
              fontSize: 16,
              color: AppColors.lightFontColor,
              fontWeight: FontWeight.w700),
          bodyMedium: TextStyle(
              fontSize: 14,
              color: AppColors.lightFontColor,
              fontWeight: FontWeight.w500),
          bodySmall: TextStyle(
              fontSize: 12, color: Colors.grey, fontWeight: FontWeight.w500),
          labelMedium: TextStyle(
              fontSize: 12, color: Colors.grey, fontWeight: FontWeight.w500),
        ),
        bottomSheetTheme: BottomSheetThemeData(
            modalBackgroundColor: AppColors.darkBackground),
        inputDecorationTheme: InputDecorationTheme(
          suffixIconColor: AppColors.lightFontColor,
          prefixIconColor: AppColors.lightFontColor,
            hintStyle: TextStyle(color: AppColors.lightFontColor),
            border: OutlineInputBorder(borderSide: BorderSide(color: AppColors.lightFontColor),)

        ));
  }

  ThemeData get darkTheme {
    return ThemeData(
        scaffoldBackgroundColor: AppColors.darkBackground,
        appBarTheme: AppBarTheme(
          backgroundColor: AppColors.darkBackground,
          foregroundColor: AppColors.darkFontColor,
          centerTitle: true,
        ),
        textTheme: TextTheme(
          headlineMedium: TextStyle(
              fontSize: 24,
              color: AppColors.darkFontColor,
              fontWeight: FontWeight.w500),
          headlineSmall: TextStyle(
              fontSize: 20,
              color: AppColors.darkFontColor,
              fontWeight: FontWeight.w700),
          titleSmall: TextStyle(
              fontSize: 16,
              color: AppColors.darkFontColor,
              fontWeight: FontWeight.w700),
          bodyMedium: TextStyle(
              fontSize: 14,
              color: AppColors.darkFontColor,
              fontWeight: FontWeight.w500),
          bodySmall: TextStyle(
              fontSize: 12, color: Colors.grey, fontWeight: FontWeight.w500),
          labelMedium: TextStyle(
              fontSize: 12, color: Colors.grey, fontWeight: FontWeight.w500),
        ),
        bottomSheetTheme: BottomSheetThemeData(
          modalBackgroundColor: AppColors.lightBackground,
        ),
        inputDecorationTheme: InputDecorationTheme(



          suffixIconColor: AppColors.darkFontColor,
          prefixIconColor: AppColors.darkFontColor,
            hintStyle: TextStyle(color: AppColors.darkFontColor),
            border: OutlineInputBorder(borderSide: BorderSide(color: AppColors.darkFontColor))
        ));
  }
}
