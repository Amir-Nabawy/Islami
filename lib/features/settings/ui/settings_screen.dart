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
              TextCenter(text1: "الإعدادات", text2: "تجربة تناسبك"),
              Expanded(
                child: ListView(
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
                      text1: "الحساب والخصوصية",
                      text2: "البريد وكلمة المرور وحذف الحساب",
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
                      text1: "الصلاة والموقع",
                      text2: "القاهرة • الهيئة المصرية",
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
                      text1: "الأذان والإشعارات",
                      text2: "الصوت والتذكيرات",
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
                      text1: "إعدادات القراءة",
                      text2: "الخط والحجم ووضع القراءة ",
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
                      text1: "اللغة والمظهر",
                      text2: "العربية • المظهر الفاتح",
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
                      text1: "التنزيل والتخزين",
                      text2: "Wi-Fi فقط • ٢٤٨ م.ب",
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
                      text1: "المساعدة وعن نُور",
                      text2: "تواصل معنا • الشروط والخصوصية",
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
