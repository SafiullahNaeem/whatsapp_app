import 'package:flutter/material.dart';

class AppColors {
  static const primary = Color(0xFF075E54);
  static const primaryDark = Color(0xFF054C43);
  static const accent = Color(0xFF25D366);
  static const accentLight = Color(0xFFDCF8C6);
  static const teal = Color(0xFF128C7E);
  static const lightBg = Color(0xFFECE5DD);
  static const chatBubbleSent = Color(0xFFDCF8C6);
  static const chatBubbleReceived = Colors.white;
  static const grey = Color(0xFF8696A0);
  static const divider = Color(0xFFE0E0E0);
  static const iconGrey = Color(0xFF667781);
  static const unread = Color(0xFF25D366);
}

class AppTheme {
  static ThemeData get light => ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: AppColors.primary,
          primary: AppColors.primary,
          secondary: AppColors.accent,
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: AppColors.primary,
          foregroundColor: Colors.white,
          elevation: 0,
          titleTextStyle: TextStyle(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
        ),
        floatingActionButtonTheme: const FloatingActionButtonThemeData(
          backgroundColor: AppColors.accent,
          foregroundColor: Colors.white,
        ),
        scaffoldBackgroundColor: Colors.white,
        useMaterial3: true,
      );
}