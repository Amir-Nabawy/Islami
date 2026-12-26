

 
import 'package:flutter/material.dart';
import 'package:islami_application/core/app_color.dart';

class PanerCart extends StatelessWidget {
  const new({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(20),
      width: double.infinity,
      decoration: BoxDecoration(
        color: Color(0xffF7EFD9),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors().backColor),
      ),
      child: Center(
        child: Text(
          "بِسْمِ اللَّهِ الرَّحْمَٰنِ الرَّحِيمِ",
          style: TextStyle(
            color: AppColors().darkColor,
            fontSize: 35,
          ),

        ),
        
      ),
      
    );
  }
}
