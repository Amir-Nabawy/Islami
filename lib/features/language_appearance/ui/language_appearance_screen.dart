import 'package:flutter/material.dart';
import 'package:islami_application/core/app_color.dart';
import 'package:islami_application/core/widgets/app_buttom.dart';
import 'package:islami_application/core/widgets/arrow_item.dart';
import 'package:islami_application/core/widgets/cart_item.dart';
import 'package:islami_application/core/widgets/text_center.dart';
import 'package:islami_application/features/settings/ui/settings_screen.dart';

class LanguageAppearanceScreen extends StatelessWidget {
  const LanguageAppearanceScreen({super.key});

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
              SizedBox(height: 50),
              TextCenter(text1: "اللغة والمظهر", text2: "على ذوقك"),
              SizedBox(height: 10),
              CartItem(text1: "العربية", text2: "لغة التطبيق", textIcon: "ع"),
              SizedBox(height: 10),
              CartItem(text1: "English", text2: "App language", textIcon: "EN"),
              SizedBox(height: 10),
              CartItem(text1: "Türkçe", text2: "Uygulama dili", textIcon: "TR"),
              SizedBox(height: 10),
              CartItem(
                text1: "داكن",
                text2: "زمردي وذهبي",
                icon: Icons.bedtime_outlined,
              ),
              SizedBox(height: 10),
              CartItem(
                text1: "فاتح",
                text2: "عاجي وأخضر",
                icon: Icons.wb_sunny_outlined,
              ),
              SizedBox(height: 10),
               AppButtom(onTap: () {
                  Navigator.pushAndRemoveUntil(
                    context,
                    MaterialPageRoute(builder: (context) => SettingScreen()),
                    (e) => false,
                  );
                },
                  text: "حفظ",
                  textColor: AppColors().darkColor,
                  color: AppColors().save,
               
              ),
            ],
          ),
        ),
      ),
    );
  }
}
