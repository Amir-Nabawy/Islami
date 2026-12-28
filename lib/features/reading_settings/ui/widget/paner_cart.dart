import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:islami_application/core/app_color.dart';

class PanerCart extends StatelessWidget {
  const PanerCart({super.key, required this.showTafsir});
final bool showTafsir;
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(20),
      width: double.infinity,
      decoration: BoxDecoration(
        color: Color(0xffF7EFD9),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors().backColor),
      ),
      child: Column(
        children: [
          Column(
            children: [
              Center(
                child: Text(
                  "bismillah_key".tr(),
                  style: TextStyle(color: AppColors().darkColor, fontSize: 35),
                ),
              ),
              if (context.locale.languageCode != 'ar')
                Text(
                  "bismillah_meaning_key".tr(),
                  textAlign: TextAlign.center,
                  style: TextStyle(color: AppColors().darkColor, fontSize: 16),
                ),
                if (showTafsir)
              SizedBox(
                height: 80,
                child: ListView(
                  padding: EdgeInsets.zero,
                  children: [
                    Text(
                      "tafsir_key".tr(),
                      textAlign: TextAlign.start,
                      style: TextStyle(
                        color: AppColors().darkColor,
                        fontSize: 16,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
