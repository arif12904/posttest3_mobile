import 'package:flutter/material.dart';
import 'screens/onboarding_screen.dart';

void main() {
  runApp(const FitzyApp());
}

class FitzyApp extends StatelessWidget {
  const FitzyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Fitzy',
      home: const OnboardingScreen(),
    );
  }
}
