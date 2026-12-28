import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:islami_application/core/widgets/arrow_item.dart';
import 'package:islami_application/core/widgets/cart_item.dart';
import 'package:islami_application/core/widgets/text_center.dart';
import 'package:islami_application/features/account_privacy/ui/account_privacy_screen.dart';
import 'package:islami_application/features/athan_notifications/ui/athan_notifications_screen.dart';
import 'package:islami_application/features/download_storage/ui/download_storage_screen.dart';
import 'package:islami_application/features/help_about_noor/ui/help_about_noor_screen.dart';
import 'package:islami_application/features/language_appearance/ui/language_appearance_screen.dart';
import 'package:islami_application/features/prayer_location/ui/prayer_location_screen.dart';
import 'package:islami_application/features/reading_settings/ui/reading_settings_screen.dart';

class SettingScreen extends StatelessWidget {
  const SettingScreen({super.key});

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
                text1: "settings_key".tr(),
                text2: "an_experience_that_suits_you_key".tr(),
              ),
              Expanded(
                child: ListView(
                  padding: EdgeInsets.symmetric(vertical: 15),
                  children: [
                    CartItem(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => AccountPrivacyScreen(),
                          ),
                        );
                      },
                      fristIcon: Icons.arrow_back_ios,
                      text1: "account_and_privacy_key".tr(),
                      text2: "email_password_and_account_deletion_key".tr(),
                      icon: Icons.person_outlined,
                    ),

                    SizedBox(height: 10),
                    CartItem(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => PrayerLocationScreen(),
                          ),
                        );
                      },
                      fristIcon: Icons.arrow_back_ios,
                      text1: "prayer_and_location_key".tr(),
                      text2: "cairo_egyptian_general_authority_key".tr(),
                      icon: Icons.location_on_outlined,
                    ),
                    SizedBox(height: 10),
                    CartItem(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => AthanNotificationsScreen(),
                          ),
                        );
                      },
                      fristIcon: Icons.arrow_back_ios,
                      text1: "athan_and_notifications_key".tr(),
                      text2: "sound_and_reminders_key".tr(),
                      icon: Icons.notifications_outlined,
                    ),
                    SizedBox(height: 10),
                    CartItem(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => ReadingSettingsScreen(),
                          ),
                        );
                      },
                      fristIcon: Icons.arrow_back_ios,
                      text1: "reading_settings_key".tr(),
                      text2: "font_size_and_reading_mode_key".tr(),
                      icon: Icons.import_contacts_outlined,
                    ),
                    SizedBox(height: 10),
                    CartItem(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => LanguageAppearanceScreen(),
                          ),
                        );
                      },
                      fristIcon: Icons.arrow_back_ios,
                      text1: "language_and_appearance_key".tr(),
                      text2: "arabic_light_theme_key".tr(),
                      icon: Icons.settings_outlined,
                    ),
                    SizedBox(height: 10),
                    CartItem(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => DownloadStorageScreen(),
                          ),
                        );
                      },
                      fristIcon: Icons.arrow_back_ios,
                      text1: "download_and_storage_key".tr(),
                      text2: "wifi_only_248_mb_key".tr(),
                      icon: Icons.download_outlined,
                    ),
                    SizedBox(height: 10),
                    CartItem(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => HelpAboutNoorScreen(),
                          ),
                        );
                      },
                      fristIcon: Icons.arrow_back_ios,
                      text1: "help_and_about_islami_key".tr(),
                      text2: "contact_us_terms_and_privacy_key".tr(),
                      icon: Icons.favorite_outline,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
