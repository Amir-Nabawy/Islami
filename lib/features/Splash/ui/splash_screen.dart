// ignore_for_file: use_build_context_synchronously

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:islami_application/core/app_color.dart';
import 'package:islami_application/features/welcome/ui/welcome_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    nextScreen();
    super.initState();
  }

  void nextScreen() {
    Future.delayed(Duration(seconds: 3), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => WelcomeScreen()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          image: DecorationImage(
            image: Image.asset("assets/back_ground.png").image,
            fit: BoxFit.cover,
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.only(
            right: 20.0,
            left: 20,
            top: 50,
            bottom: 20,
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SizedBox(height: 70),
              Image.asset(
                "assets/Gemini_Generated_Image_06397b65ac91a37d.png",
                width: 200,
              ),
              SizedBox(height: 50),
              Text(
                "app_name".tr(),
                style: TextStyle(
                  fontFamily: "Amiri",
                  fontSize: 50,
                  color: AppColors().backColor,
                ),
              ),
              SizedBox(height: 20),
              Text("splash_subtitle".tr(), style: TextStyle(fontWeight: .w700)),
              SizedBox(height: 170),
              Text("loading".tr(), style: TextStyle(fontWeight: .w700)),
            ],
          ),
        ),
      ),
    );
  }
}
