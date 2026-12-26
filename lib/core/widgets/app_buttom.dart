import 'package:flutter/material.dart';
import 'package:islami_application/core/app_color.dart';

class AppButtom extends StatelessWidget {
  const AppButtom({
    super.key,
    required this.text,
    required this.textColor,
    required this.color,
    this.onTap,
  });
  final String text;
  final Color textColor;
  final Color color;
  final void Function()?onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(16),
        width: double.infinity,
        decoration: BoxDecoration(
          color: color,
          border: Border.all(color: AppColors().backColor),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(
          text,
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w700,
            color: textColor,
          ),
        ),
      ),
    );
  }
}
