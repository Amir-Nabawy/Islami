import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:islami_application/core/app_color.dart';
import 'package:islami_application/core/widgets/app_buttom.dart';
import 'package:islami_application/core/widgets/arrow_item.dart';
import 'package:islami_application/core/widgets/text_center.dart';
import 'package:islami_application/core/widgets/text_field.dart';
import 'package:islami_application/features/home/ui/home_screen.dart';

class SignupScreen extends StatelessWidget {
  const SignupScreen({super.key});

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
              SizedBox(height: 30),
              ArrowItem(),
              SizedBox(height: 40),
              TextCenter(
                text1: "create_account/".tr(),
                size: 5,
                text2: "start_your_journey".tr(),
              ),
              SizedBox(height: 25),
              ItemTextField(nameText: "name".tr()),
              SizedBox(height: 5),
              ItemTextField(nameText: "email".tr()),
              SizedBox(height: 5),
              ItemTextField(nameText: "password".tr()),
              SizedBox(height: 5),
              ItemTextField(nameText: "confirm_password".tr()),
              SizedBox(height: 10),
              AppButtom(
                onTap: () {
                  Navigator.pushAndRemoveUntil(
                    context,
                    MaterialPageRoute(builder: (context) => HomeScreen()),
                    (e) => false,
                  );
                },
                num: 40,
                text: "create_account_btn".tr(),
                textColor: AppColors().black,
                color: AppColors().save,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
