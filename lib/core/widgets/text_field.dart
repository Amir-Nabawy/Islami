import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:islami_application/core/app_color.dart';

class ItemTextField extends StatelessWidget {
  const ItemTextField({super.key, this.nameText, this.icon, this.text});
  final String? text;
  final String? nameText;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (nameText != null) Text(nameText!),
        SizedBox(height: 10),
        TextFormField(
          cursorColor: AppColors().backColor,
          style: TextStyle(
            color: Color(0xffF7EFD9),
            fontFamily: "Cairo",
            fontSize: 24,
          ),
          decoration: InputDecoration(
            filled: true,
            fillColor: AppColors().cartText,
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(35),
              borderSide: BorderSide(color: AppColors().save),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(35),
              borderSide: BorderSide(color: AppColors().save),
            ),
            errorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(35),
              borderSide: BorderSide(color: Colors.red),
            ),
            prefixIcon: icon != null
                ? Icon(icon!, color: AppColors().save, size: 28)
                : null,
            labelText: text?.tr(),
            labelStyle: TextStyle(color: Colors.grey),
          ),
        ),
      ],
    );
  }
}
