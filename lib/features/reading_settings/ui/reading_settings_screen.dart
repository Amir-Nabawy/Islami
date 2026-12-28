import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:islami_application/core/app_color.dart';
import 'package:islami_application/core/widgets/app_buttom.dart';
import 'package:islami_application/core/widgets/arrow_item.dart';
import 'package:islami_application/core/widgets/cart_item.dart';
import 'package:islami_application/core/widgets/text_center.dart';
import 'package:islami_application/features/reading_settings/ui/widget/paner_cart.dart';
import 'package:islami_application/features/settings/ui/settings_screen.dart';

class ReadingSettingsScreen extends StatefulWidget {
  const ReadingSettingsScreen({super.key});

  @override
  State<ReadingSettingsScreen> createState() => _ReadingSettingsScreenState();
}

class _ReadingSettingsScreenState extends State<ReadingSettingsScreen> {
  bool showTafsir = false;
  bool on = true;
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
                ArrowItem(),
                SizedBox(height: 60),
                TextCenter(
                  text1: "reading_settings_key".tr(),
                  text2: "eye_friendly_reading_key".tr(),
                ),
                SizedBox(height: 15),
                PanerCart(showTafsir: showTafsir),
                SizedBox(height: 10),
                CartItem(
                  fristIcon: Icons.arrow_back_ios,
                  text1: "font_type_key".tr(),
                  text2: "uthmani_key".tr(),
                  icon: Icons.import_contacts_outlined,
                ),
                SizedBox(height: 10),
                CartItem(
                  iconPles: Icons.add,
                  iconMin: Icons.remove,
                  text1: "font_size_key".tr(),
                  text2: "medium_key".tr(),
                  icon: Icons.format_size,
                ),
                SizedBox(height: 10),
                CartItem(
                  value: showTafsir,
                  onChanged: (value) {
                    setState(() {
                      showTafsir = value;
                    });
                  },
                  text1: "show_tafsir_key".tr(),
                  text2: "below_the_verse_key".tr(),
                  icon: Icons.import_contacts_outlined,
                ),
                SizedBox(height: 10),
                CartItem(
                  value: on,
                  onChanged: (value) {
                    setState(() {
                      on = value;
                    });
                  },
                  text1: "keep_screen_on_key".tr(),
                  text2: "while_reading_key".tr(),
                  icon: Icons.light_mode_outlined,
                ),
                SizedBox(height: 10),

                AppButtom(
                  onTap: () {
                    Navigator.pushAndRemoveUntil(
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
      ),
    );
  }
}
