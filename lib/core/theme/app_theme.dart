import 'package:flixora/core/theme/app_colors.dart';
import 'package:flutter/material.dart';

class ThemeApp {
  // ===== LIGHT MODE =====
  static ThemeData lightMode = ThemeData(
    brightness: Brightness.light,
    primaryColor: AppColors.kPrimaryColor,
    scaffoldBackgroundColor: AppColors.formBackgroundColor,
    iconTheme: const IconThemeData(
      color: AppColors.secondaryTextColor,
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: AppColors.formBackgroundColor,
      elevation: 0,
      iconTheme: IconThemeData(
        color: AppColors.bodyTextColor,
      ),
      titleTextStyle: TextStyle(
        color: AppColors.bodyTextColor, 
        fontSize: 20,
        fontWeight: FontWeight.bold,
      ),
    ),
    colorScheme: const ColorScheme.light(
      background: AppColors.formBackgroundColor,
      primary: AppColors.kPrimaryColor,
      secondary: AppColors.secondaryColor,
      surface: AppColors.background,
    ),
  );

  // ===== DARK MODE =====
  static ThemeData darkMode = ThemeData(
    brightness: Brightness.dark,
    primaryColor: AppColors.kPrimaryColordark,
    scaffoldBackgroundColor: AppColors.formBackgroundColordark,
    iconTheme: const IconThemeData(
      color: AppColors.secondaryTextColordark,
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: AppColors.formBackgroundColordark,
      elevation: 0,
      iconTheme: IconThemeData(
        color: AppColors.titleColordark,
      ),
      titleTextStyle: TextStyle(
        color: AppColors.titleColordark, 
        fontSize: 20,
        fontWeight: FontWeight.bold,
      ),
    ),
    colorScheme: const ColorScheme.dark(
      background: AppColors.formBackgroundColordark,
      primary: AppColors.kPrimaryColordark,
      secondary: AppColors.secondaryColordark,
      surface: Color(0xFF1E1E1E),
    ),
  );
}