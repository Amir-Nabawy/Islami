// ignore_for_file: use_null_aware_elements

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:islami_application/core/app_color.dart';

class CartItem extends StatelessWidget {
  final String text1;
  final String? text2;
  final String? textIcon;
  final IconData? icon;
  final IconData? fristIcon;
  final IconData? iconPles;
  final IconData? iconMin;
  final bool? value;
  final void Function(bool)? onChanged;
  final void Function()? onTap;
  final bool? ckick;
  const CartItem({
    super.key,
    this.textIcon,
    this.onTap,
    this.value,
    this.onChanged,
    required this.text1,
    this.iconPles,
    this.iconMin,
    this.text2,
    this.icon,
    this.ckick,
    this.fristIcon,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
     
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.all(15),
        decoration: BoxDecoration(
          color: Color(0xff0C3827),
          borderRadius: BorderRadius.circular(25),
          border: Border.all(color: AppColors().backColor),
          gradient: LinearGradient(
            begin: AlignmentGeometry.centerRight,
            end: AlignmentGeometry.centerEnd,
            colors: [
              Color(0xff134B37).withValues(alpha: .70),
              Color(0xff072319).withValues(alpha: 1),
            ],
          ),
        ),
        child: Row(
          children: [
            Row(
              children: [ 
                if (ckick == true) Icon(Icons.check),
                if (iconMin != null) Icon(iconMin!),
                if (iconPles != null) Icon(iconPles!),
              ],
            ),

            if (value != null && onChanged != null)
              CupertinoSwitch(
                thumbColor: AppColors().darkColor,
                inactiveTrackColor: AppColors().inactive,
                activeTrackColor: AppColors().backColor,
                value: value!,
                onChanged: onChanged,
              ),
            if (fristIcon != null) Icon(fristIcon!),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    text1,
                    style: TextStyle(fontSize: 22, fontWeight: .w800),
                  ),
                  if (text2 != null)
                    Text(
                      text2!,
                      style: TextStyle(fontSize: 16, fontWeight: .w500),
                    ),
                ],
              ),
            ),
            SizedBox(width: 10),
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: AppColors().darkColor,
                shape: BoxShape.circle,
              ),

              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  if (icon != null) Icon(icon!, size: 25),
                  if (textIcon != null)
                    Text(
                      textIcon!,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: .w500,
                        color: AppColors().backColor,
                      ),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
