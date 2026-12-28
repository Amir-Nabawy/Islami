import 'package:flutter/material.dart';
import 'package:islami_application/core/app_color.dart';

class ArrowItem extends StatelessWidget {
  const ArrowItem({super.key});

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: AlignmentGeometry.centerLeft,
      child: Container(
        width: 50,
        height: 50,
        decoration: BoxDecoration(
          color: AppColors().darkColor,
          shape: BoxShape.circle,
          border: Border.all(color: AppColors().backColor),
        ),
        child: InkWell(
          customBorder: const CircleBorder(),
          onTap: () {
            Navigator.pop(context);
          },
          child: Center(child: Icon(Icons.arrow_back_ios_new)),
        ),
      ),
    );
  }
}
