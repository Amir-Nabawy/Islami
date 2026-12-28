import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:islami_application/core/widgets/arrow_item.dart';
import 'package:islami_application/core/widgets/cart_item.dart';
import 'package:islami_application/core/widgets/text_center.dart';

class HelpAboutNoorScreen extends StatelessWidget {
  const HelpAboutNoorScreen({super.key});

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
                text1: "help_and_about_islami_key".tr(),
                text2: "we_are_here_to_help_you_key".tr(),
              ),
              SizedBox(height: 15),
              CartItem(
                text1: "faqs_key".tr(),
                icon: Icons.favorite_outline,
                fristIcon: Icons.arrow_back_ios,
              ),
              SizedBox(height: 10),
              CartItem(
                text1: "contact_us_key".tr(),
                icon: Icons.person_outline,
                fristIcon: Icons.arrow_back_ios,
              ),

              SizedBox(height: 10),
              CartItem(
                text1: "report_an_issue_key".tr(),
                icon: Icons.notifications_outlined,
                fristIcon: Icons.arrow_back_ios,
              ),
              SizedBox(height: 10),
              CartItem(
                text1: "terms_and_conditions_key".tr(),
                icon: Icons.import_contacts_outlined,
                fristIcon: Icons.arrow_back_ios,
              ),
              SizedBox(height: 10),
              CartItem(
                text1: "privacy_policy_key".tr(),
                icon: Icons.import_contacts_outlined,
                fristIcon: Icons.arrow_back_ios,
              ),
              SizedBox(height: 10),
              CartItem(
                text1: "rate_the_app_key".tr(),
                icon: Icons.favorite_outline,
                fristIcon: Icons.arrow_back_ios,
              ),
              SizedBox(height: 10),
            ],
          ),
        ),
      ),
    );
  }
}
