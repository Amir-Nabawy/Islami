import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:islami_application/core/app_color.dart';
import 'package:islami_application/core/widgets/app_buttom.dart';
import 'package:islami_application/core/widgets/text_center.dart';
import 'package:islami_application/features/home/ui/home_screen.dart';
import 'package:islami_application/features/login/ui/login_screen.dart';
import 'package:islami_application/features/signup/ui/signup_screen.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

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
            children: [
              SizedBox(height: 120),
              TextCenter(
                text1: "app_brand_noor".tr(),
                size: 10,
                text2: "noor_tagline".tr(),
              ),
              SizedBox(height: 250),
              AppButtom(
                color: AppColors().darkColor,
                text: "noor_features_summary".tr(),
              ),
              SizedBox(height: 13),
              AppButtom(
                text: "start_journey".tr(),
                textColor: Colors.black,
                color: AppColors().save,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => SignupScreen()),
                  );
                },
              ),
              SizedBox(height: 13),
              AppButtom(
                text: "already_have_account".tr(),
                textColor: AppColors().save,
                color: AppColors().darkColor,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => LoginScreen()),
                  );
                },
              ),
              SizedBox(height: 13),
              AppButtom(
                text: "continue_as_guest".tr(),
                textColor: AppColors().save,
                color: AppColors().darkColor,
                onTap: () {
                  Navigator.pushAndRemoveUntil(
                    context,
                    MaterialPageRoute(builder: (context) => HomeScreen()),
                    (e) => false,
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
