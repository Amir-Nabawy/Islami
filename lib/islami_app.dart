import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:islami_application/core/app_color.dart';
import 'package:islami_application/features/Splash/ui/splash_screen.dart';

class IslamiApp extends StatelessWidget {
  const IslamiApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      localizationsDelegates: context.localizationDelegates,
      supportedLocales: context.supportedLocales,
      locale: context.locale,

      title: "Islami",
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: Colors.transparent,
        textTheme: TextTheme(
          bodyMedium: TextStyle(
            color: Color(0xffF7EFD9),
            fontSize: 16,
            fontWeight: .w700,
          ),
        ),
        iconTheme: IconThemeData(color: AppColors().backColor, size: 25),
        fontFamily: "Cairo",
      ),
      home: SplashScreen(),
    );
  }
}
