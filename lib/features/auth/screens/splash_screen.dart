import 'dart:async';

import 'package:flutter/material.dart';
import 'package:vdemo/core/constants/app_colors.dart';
import 'package:vdemo/core/constants/app_images.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _navigateToLogin();
  }

  void _navigateToLogin() {
    Timer(const Duration(seconds: 2), () {
      Navigator.pushNamed(context, '/LoginScreen');
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white, // or Theme.of(context).primaryColor
      body: SizedBox.expand(
        child: FittedBox(
          fit: BoxFit.cover, // Ensures full screen image
          child: Image.asset(AppImages.splash),
        ),
      ),
    );
  }
}
