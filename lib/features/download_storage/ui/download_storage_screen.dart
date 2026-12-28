import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:islami_application/core/app_color.dart';
import 'package:islami_application/core/widgets/app_buttom.dart';
import 'package:islami_application/core/widgets/arrow_item.dart';
import 'package:islami_application/core/widgets/cart_item.dart';
import 'package:islami_application/core/widgets/text_center.dart';
import 'package:islami_application/features/settings/ui/settings_screen.dart';

class DownloadStorageScreen extends StatefulWidget {
  const DownloadStorageScreen({super.key});

  @override
  State<DownloadStorageScreen> createState() => _DownloadStorageScreenState();
}

class _DownloadStorageScreenState extends State<DownloadStorageScreen> {
  bool count = true;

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
              SizedBox(height: 70),
              TextCenter(
                text1: "download_and_storage_key".tr(),
                text2: "listen_offline_key".tr(),
              ),
              SizedBox(height: 15),
              CartItem(
                value: count,
                onChanged: (value) {
                  setState(() {
                    count = value;
                  });
                },
                text1: "download_over_wifi_only_key".tr(),
                text2: "save_mobile_data_key".tr(),
                icon: Icons.download_outlined,
              ),
              SizedBox(height: 10),
              CartItem(
                fristIcon: Icons.close,
                text1: "surah_al_fatihah_key".tr(),
                text2: "mohamed_siddiq_al_minshawi_key".tr(),
                icon: Icons.download_outlined,
              ),
              SizedBox(height: 10),
              CartItem(
                fristIcon: Icons.close,
                text1: "surah_al_baqarah_key".tr(),
                text2: "mohamed_siddiq_al_minshawi_key".tr(),
                icon: Icons.download_outlined,
              ),
              SizedBox(height: 10),
              CartItem(
                fristIcon: Icons.arrow_back_ios,
                text1: "audio_quality_key".tr(),
                text2: "high_key".tr(),
                icon: Icons.import_contacts_outlined,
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
                text: "delete_all_downloads_key".tr(),
                textColor: AppColors().backColor,
                color: AppColors().darkColor,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
