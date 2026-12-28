import 'package:easy_localization/easy_localization.dart';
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
              TextCenter(
                text1: "account_and_privacy_key".tr(),
                text2: "your_data_is_safe_key".tr(),
              ),
              SizedBox(height: 15),
              CartItem(
                fristIcon: Icons.arrow_back_ios,
                text1: "edit_profile_key".tr(),
                text2: "name_and_photo_key".tr(),
                icon: Icons.person_outlined,
              ),
              SizedBox(height: 10),
              CartItem(
                fristIcon: Icons.arrow_back_ios,
                text1: "email_key".tr(),
                text2: "amir@gamil.com".tr(),
                icon: Icons.person_outlined,
              ),
              SizedBox(height: 10),
              CartItem(
                fristIcon: Icons.arrow_back_ios,
                text1: "change_password_key".tr(),
                icon: Icons.lock_reset,
              ),
              SizedBox(height: 10),
              CartItem(
                fristIcon: Icons.arrow_back_ios,
                text1: "privacy_policy_key".tr(),
                icon: Icons.privacy_tip_outlined,
              ),
              SizedBox(height: 10),
              InkWell(
                onTap: () {},
                child: AppButtom(
                  text: "log_out_key".tr(),
                  textColor: AppColors().backColor,
                  color: AppColors().darkColor,
                ),
              ),
              SizedBox(height: 10),
              InkWell(
                onTap: () {},
                child: AppButtom(
                  text: "delete_account_key".tr(),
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
