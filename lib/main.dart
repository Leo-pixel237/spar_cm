import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'theme/spar_theme.dart';
import 'screens/onboarding_screen.dart';

void main() {
  runApp(const SparApp());
}

class SparApp extends StatelessWidget {
  const SparApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'SPAR Cameroun',
      debugShowCheckedModeBanner: false,
      theme: SparTheme.theme,
      home: const OnboardingScreen(),
    );
  }
}