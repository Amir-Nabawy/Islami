import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:islami_application/core/widgets/arrow_item.dart';
import 'package:islami_application/core/widgets/cart_item.dart';
import 'package:islami_application/core/widgets/text_center.dart';

class AthanNotificationsScreen extends StatefulWidget {
  const AthanNotificationsScreen({super.key});

  @override
  State<AthanNotificationsScreen> createState() =>
      _AthanNotificationsScreenState();
}

class _AthanNotificationsScreenState extends State<AthanNotificationsScreen> {
  bool coun = true;
  bool counter = true;
  bool on = true;
  bool oon = true;
  bool count = true;
  bool oun = true;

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
                text1: "athan_and_notifications_key".tr(),
                text2: "never_miss_a_prayer_key".tr(),
              ),
              Expanded(
                child: ListView(
                  padding: EdgeInsets.symmetric(vertical: 15),

                  children: [
                    CartItem(
                      value: coun,
                      onChanged: (value) {
                        setState(() {
                          coun = value;
                        });
                      },
                      text1: "fajr_key".tr(),
                      text2: "athan_alert_key".tr(),
                      icon: Icons.notifications_none_outlined,
                    ),
                    SizedBox(height: 10),
                    CartItem(
                      value: counter,
                      onChanged: (value) {
                        setState(() {
                          counter = value;
                        });
                      },
                      text1: "dhuhr_key".tr(),
                      text2: "athan_alert_key".tr(),
                      icon: Icons.notifications_none_outlined,
                    ),
                    SizedBox(height: 10),
                    CartItem(
                      value: count,
                      onChanged: (value) {
                        setState(() {
                          count = value;
                        });
                      },
                      text1: "asr_key".tr(),
                      text2: "athan_alert_key".tr(),
                      icon: Icons.notifications_none_outlined,
                    ),
                    SizedBox(height: 10),
                    CartItem(
                      value: on,
                      onChanged: (value) {
                        setState(() {
                          on = value;
                        });
                      },
                      text1: "maghrib_key".tr(),
                      text2: "athan_alert_key".tr(),
                      icon: Icons.notifications_none_outlined,
                    ),
                    SizedBox(height: 10),
                    CartItem(
                      value: oon,
                      onChanged: (value) {
                        setState(() {
                          oon = value;
                        });
                      },
                      text1: "isha_key".tr(),
                      text2: "athan_alert_key".tr(),
                      icon: Icons.notifications_none_outlined,
                    ),
                    SizedBox(height: 10),
                    CartItem(
                      fristIcon: Icons.arrow_back_ios,
                      text1: "muazzin_voice_key".tr(),
                      text2: "full_athan_key".tr(),
                      icon: Icons.favorite_outline,
                    ),
                    SizedBox(height: 10),
                    CartItem(
                      value: oun,
                      onChanged: (value) {
                        setState(() {
                          oun = value;
                        });
                      },
                      text1: "athkar_reminders_key".tr(),
                      text2: "morning_and_evening_key".tr(),
                      icon: Icons.import_contacts_outlined,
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
