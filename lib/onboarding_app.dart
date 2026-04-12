import 'package:flutter/material.dart';
import '/presentation/auth/purple_signup_screen.dart';
import '/core/resources/app_colors.dart';
import '/core/resources/app_text_styles.dart';

class OnboardingApp extends StatelessWidget{
  const OnboardingApp({super.key});

@override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const PurpleSignupScreen(),
      theme: ThemeData(
        scaffoldBackgroundColor: AppColors.whiteColor,
        fontFamily: AppTextStyles.fontFamily
      )
    );
  }
}