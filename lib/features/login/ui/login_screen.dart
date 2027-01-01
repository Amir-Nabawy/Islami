import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:islami_application/core/app_color.dart';
import 'package:islami_application/core/widgets/app_buttom.dart';
import 'package:islami_application/core/widgets/text_field.dart';
import 'package:islami_application/features/home/ui/home_screen.dart';
import 'package:islami_application/features/login/widget/item_circle.dart';
import 'package:islami_application/features/signup/ui/signup_screen.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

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
          child: SingleChildScrollView(
            child: Column(
              children: [
                SizedBox(height: 50),
                Image.asset(
                  "assets/Gemini_Generated_Image_06397b65ac91a37d.png",
                  width: 110,
                ),
                SizedBox(height: 40),
                Text(
                  "welcome_back".tr(),
                  style: TextStyle(fontSize: 40, fontFamily: "Amiri"),
                ),
                SizedBox(height: 30),
                ItemTextField(text: "email_hint", icon: Icons.mail_outline),
                SizedBox(height: 15),
                ItemTextField(text: "password_hint", icon: Icons.lock_outline),
                SizedBox(height: 30),
                AppButtom(
                  text: "login_key".tr(),
                  textColor: AppColors().black,
                  color: AppColors().save,
                  num: 35,
                  onTap: () {
                    Navigator.pushAndRemoveUntil(
                      context,
                      MaterialPageRoute(builder: (context) => HomeScreen()),
                      (e) => false,
                    );
                  },
                ),
                SizedBox(height: 20),
                Text("or_continue_with".tr()),
                SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    ItemCircle(
                      image:
                          "assets/Gemini_Generated_Image_904a9563082dc85e.png",
                      ontap: () {},
                    ),
                    SizedBox(width: 10),
                    ItemCircle(
                      ontap: () {},
                      image:
                          "assets/Gemini_Generated_Image_cfdef819f383f4a0.png",
                    ),
                    SizedBox(width: 10),
                    ItemCircle(
                      ontap: () {},
                      image:
                          "assets/Gemini_Generated_Image_4c99a4c9f57a0daf.png",
                    ),
                  ],
                ),
                SizedBox(height: 15),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "no_account_prefix".tr(),
                      style: TextStyle(fontSize: 14),
                    ),
                    InkWell(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => SignupScreen(),
                          ),
                        );
                      },
                      child: Text(
                        "create_account".tr(),
                        style: TextStyle(color: AppColors().save, fontSize: 14),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
