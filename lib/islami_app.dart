import 'package:flutter/material.dart';
import 'package:islami_application/core/app_color.dart';
import 'package:islami_application/features/settings/ui/settings_screen.dart';

class IslamiApp extends StatelessWidget {
  const IslamiApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Islami",
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: Colors.transparent,
        textTheme: TextTheme(bodyMedium: TextStyle(color: Color(0xffF7EFD9))),
        iconTheme: IconThemeData(color: AppColors().backColor, size: 25),
      ),
      home: SettingScreen(),
    );
  }
}
