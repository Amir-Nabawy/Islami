import 'package:flutter/material.dart';
import 'package:islami_application/core/app_color.dart';
import 'package:islami_application/core/widgets/app_buttom.dart';
import 'package:islami_application/core/widgets/arrow_item.dart';
import 'package:islami_application/core/widgets/cart_item.dart';
import 'package:islami_application/core/widgets/text_center.dart';
import 'package:islami_application/features/settings/ui/settings_screen.dart';

class PrayerLocationScreen extends StatefulWidget {
  const PrayerLocationScreen({super.key});

  @override
  State<PrayerLocationScreen> createState() => _PrayerLocationScreenState();
}

class _PrayerLocationScreenState extends State<PrayerLocationScreen> {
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
              SizedBox(height: 60),
              TextCenter(text1: "الصلاة والموقع", text2: "القاهرة، مصر"),
              SizedBox(height: 15),
              CartItem(
                value: count,
                onChanged: (value) {
                  setState(() {
                    count = value;
                  });
                },
                text1: "تحديد الموقع تلقائيًا",
                text2: "باستخدام GPS",
                icon: Icons.location_on_outlined,
              ),
              SizedBox(height: 10),
              CartItem(
                fristIcon: Icons.arrow_back_ios,
                text1: "المدينة",
                text2: "القاهرة",
                icon: Icons.location_on_outlined,
              ),
              SizedBox(height: 10),
              CartItem(
                fristIcon: Icons.arrow_back_ios,

                text1: "طريقة الحساب",
                text2: "الهيئة المصرية العامة للمساحة",
                icon: Icons.calculate_outlined,
              ),
              SizedBox(height: 10),
              CartItem(
                fristIcon: Icons.arrow_back_ios,

                text1: "مذهب العصر",
                text2: "الشافعي",
                icon: Icons.explore_outlined,
              ),
              SizedBox(height: 10),
              CartItem(
                fristIcon: Icons.arrow_back_ios,

                text1: "تعديل المواقيت يدويًا",
                text2: "بالدقائق",
                icon: Icons.notifications_none_outlined,
              ),
              SizedBox(height: 15),
              AppButtom(
                onTap: () {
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
