import 'package:flutter/material.dart';
import 'screens/auth/app_theme.dart';
import 'screens/auth/screen1_splash.dart';

void main() => runApp(const AuthFlowApp());

class AuthFlowApp extends StatelessWidget {
  const AuthFlowApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'WhatsApp Clone — Auth Flow (Screens 1-7)',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      home: const SplashScreen(),
    );
  }
}