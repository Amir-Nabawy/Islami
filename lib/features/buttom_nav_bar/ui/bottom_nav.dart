import 'package:flutter/material.dart';
import 'package:islami_application/features/settings/ui/settings_screen.dart';

class ButtomNavBar extends StatelessWidget {
  const ButtomNavBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      body: SettingScreen(),
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Colors.transparent,

        unselectedItemColor: Color.fromARGB(255, 116, 149, 141),
        selectedItemColor: Color(0xff126B55),
        type: BottomNavigationBarType.fixed,
        items: [
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            label: "حسابى ",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.school_outlined),
            label: "تعلّم ",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.nightlight_round),
            label: "عباداتي ",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.import_contacts_outlined),
            label: "القرآن ",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            label: "الرئيسية ",
          ),
        ],
      ),
    );
  }
}
