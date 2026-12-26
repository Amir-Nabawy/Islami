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
              TextCenter(text1: "المساعدة وعن نُور", text2: "نحن هنا لمساعدتك"),
              SizedBox(height: 15),
              CartItem(
                text1: "الأسئلة الشائعة",
                icon: Icons.favorite_outline,
                fristIcon: Icons.arrow_back_ios,
              ),
              SizedBox(height: 10),
              CartItem(
                text1: "تواصل معنا",
                icon: Icons.person_outline,
                fristIcon: Icons.arrow_back_ios,
              ),

              SizedBox(height: 10),
              CartItem(
                text1: "الإبلاغ عن مشكلة",
                icon: Icons.notifications_outlined,
                fristIcon: Icons.arrow_back_ios,
              ),
              SizedBox(height: 10),
              CartItem(
                text1: "الشروط والأحكام",
                icon: Icons.import_contacts_outlined,
                fristIcon: Icons.arrow_back_ios,
              ),
              SizedBox(height: 10),
              CartItem(
                text1: "سياسة الخصوصية",
                icon: Icons.import_contacts_outlined,
                fristIcon: Icons.arrow_back_ios,
              ),
              SizedBox(height: 10),
              CartItem(
                text1: "قيّم التطبيق",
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
