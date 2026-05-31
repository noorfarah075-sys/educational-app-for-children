import 'package:flutter/material.dart';
import 'app_colors.dart';

class AppTheme {
  static ThemeData get themeData => ThemeData(
    scaffoldBackgroundColor: AppColors.scaffoldBg,
    fontFamily: 'Roboto',
    textTheme: const TextTheme(
      headlineMedium: TextStyle(
        fontSize: 30,
        fontWeight: FontWeight.bold,
        color: AppColors.titleColor,
      ),
      titleMedium: TextStyle(
        fontSize: 16,
        color: AppColors.subtitleColor,
      ),
    ),
    useMaterial3: true,
  );
}
