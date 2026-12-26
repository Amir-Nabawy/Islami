import 'package:flutter/material.dart';
import 'package:islami_application/core/app_color.dart';
import 'package:islami_application/core/widgets/app_buttom.dart';
import 'package:islami_application/core/widgets/arrow_item.dart';
import 'package:islami_application/core/widgets/cart_item.dart';
import 'package:islami_application/core/widgets/text_center.dart';

class AccountPrivacyScreen extends StatelessWidget {
  const AccountPrivacyScreen({super.key});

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
              ArrowItem(),
              SizedBox(height: 60),
              TextCenter(text1: "الحساب والخصوصية", text2: "بياناتك في أمان"),
              SizedBox(height: 15),
              CartItem(
                fristIcon: Icons.arrow_back_ios,
                text1: "تعديل الملف الشخصي",
                text2: "الاسم والصورة",
                icon: Icons.person_outlined,
              ),
              SizedBox(height: 10),
              CartItem(
                fristIcon: Icons.arrow_back_ios,
                text1: "البريد الإلكتروني",
                text2: "amir@gamil.com",
                icon: Icons.person_outlined,
              ),
              SizedBox(height: 10),
              CartItem(
                fristIcon: Icons.arrow_back_ios,
                text1: "تغيير كلمة المرور",
                icon: Icons.lock_reset,
              ),
              SizedBox(height: 10),
              CartItem(
                fristIcon: Icons.arrow_back_ios,
                text1: "سياسة الخصوصية",
                icon: Icons.privacy_tip_outlined,
              ),
              SizedBox(height: 10),
              InkWell(
                onTap: () {},
                child: AppButtom(
                  text: "تسجيل الخروج",
                  textColor: AppColors().backColor,
                  color: AppColors().darkColor,
                ),
              ),
              SizedBox(height: 10),
              InkWell(
                onTap: () {},
                child: AppButtom(
                  text: "حذف الحساب",
                  textColor: AppColors().backColor,
                  color: AppColors().darkColor,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
