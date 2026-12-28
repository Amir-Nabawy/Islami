import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:islami_application/core/app_color.dart';
import 'package:islami_application/core/widgets/app_buttom.dart';
import 'package:islami_application/core/widgets/arrow_item.dart';
import 'package:islami_application/core/widgets/cart_item.dart';
import 'package:islami_application/core/widgets/text_center.dart';
import 'package:islami_application/features/settings/ui/settings_screen.dart';

class LanguageAppearanceScreen extends StatefulWidget {
  const LanguageAppearanceScreen({super.key});

  @override
  State<LanguageAppearanceScreen> createState() =>
      _LanguageAppearanceScreenState();
}

class _LanguageAppearanceScreenState extends State<LanguageAppearanceScreen> {
  String? language;

  bool ckeckDart = true;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    language ??= context.locale.languageCode;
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
            children: [
              ArrowItem(),
              SizedBox(height: 50),
              TextCenter(
                text1: "language_and_appearance_key".tr(),
                text2: "your_way_key".tr(),
              ),
              SizedBox(height: 10),
              CartItem(
                text1: "arabic_key".tr(),
                text2: "app_language_ar_key".tr(),
                textIcon: "ع",
                ckick: language == "ar",
                onTap: () {
                  setState(() {
                    language = "ar";
                  });
                },
              ),
              SizedBox(height: 10),
              CartItem(
                text1: "english_key".tr(),
                text2: "app_language_en_key".tr(),
                textIcon: "EN",
                ckick: language == "en",
                onTap: () {
                  setState(() {
                    language = "en";
                  });
                },
              ),
              SizedBox(height: 10),
              CartItem(
                text1: "turkish_key".tr(),
                text2: "app_language_tr_key".tr(),
                textIcon: "TR",
                ckick: language == "tr",
                onTap: () {
                  setState(() {
                    language = "tr";
                  });
                },
              ),
              SizedBox(height: 10),
              CartItem(
                text1: "dark_key".tr(),
                text2: "emerald_and_gold_key".tr(),
                icon: Icons.bedtime_outlined,
                ckick: ckeckDart,
                onTap: () {
                  setState(() {
                    ckeckDart = true;
                  });
                },
              ),
              SizedBox(height: 10),
              CartItem(
                text1: "light_key".tr(),
                text2: "ivory_and_green_key".tr(),
                icon: Icons.wb_sunny_outlined,
                ckick: !ckeckDart,
                onTap: () {
                  setState(() {
                    ckeckDart = false;
                  });
                },
              ),
              SizedBox(height: 10),
              AppButtom(
                onTap: () async {
                  await context.setLocale(Locale(language!));
                  if (context.mounted) return;
                  Navigator.pushAndRemoveUntil(
                    // ignore: use_build_context_synchronously
                    context,
                    MaterialPageRoute(builder: (context) => SettingScreen()),
                    (e) => false,
                  );
                },
                text: "save_key".tr(),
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
