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
  bool off = false;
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
          child: Column(
            children: [
              ArrowItem(),
              SizedBox(height: 60),
              TextCenter(text1: "إعدادات القراءة", text2: "قراءة مريحة للعين"),
              SizedBox(height: 15),
              PanerCart(),
              SizedBox(height: 10),
              CartItem(
                fristIcon: Icons.arrow_back_ios,
                text1: "نوع الخط",
                text2: "عثماني",
                icon: Icons.import_contacts_outlined,
              ),
              SizedBox(height: 10),
              CartItem(
                iconPles: Icons.add,
                iconMin: Icons.remove,
                text1: "حجم الخط",
                text2: "متوسط",
                icon: Icons.format_size,
              ),
              SizedBox(height: 10),
              CartItem(
                value: off,
                onChanged: (value) {
                  setState(() {
                    off = value;
                  });
                },
                text1: "عرض التفسير",
                text2: "تحت الآية",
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
                text1: "إبقاء الشاشة مضاءة",
                text2: "أثناء القراءة",
                icon: Icons.light_mode_outlined,
              ),
              SizedBox(height: 10),
              
                 AppButtom( onTap: () {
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
