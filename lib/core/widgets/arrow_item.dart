import 'package:flutter/material.dart';
import 'package:islami_application/core/app_color.dart';

class ArrowItem extends StatelessWidget {
  const ArrowItem({super.key});

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: AlignmentGeometry.centerLeft,
      child: Container(
        padding: EdgeInsets.only(left: 11),
        width: 50,
        height: 50,
        decoration: BoxDecoration(
          color: AppColors().darkColor,
          shape: BoxShape.circle,
          border: Border.all(color: AppColors().backColor),
        ),
        child: Center(
          child: InkWell(
            onTap: () {
              Navigator.pop(context);
            },
            child: Icon(Icons.arrow_back_ios),
          ),
        ),
      ),
    );
  }
}
