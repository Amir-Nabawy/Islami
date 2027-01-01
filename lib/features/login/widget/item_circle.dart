import 'package:flutter/material.dart';

class ItemCircle extends StatelessWidget {
  const ItemCircle({super.key, this.ontap, required this.image});
  final String image;
  final void Function()? ontap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: ontap,
      child: Container(
        padding: EdgeInsets.all(15),
        decoration: BoxDecoration(color: Colors.white, shape: BoxShape.circle),
        child: Column(children: [Image.asset(image, width: 40)]),
      ),
    );
  }
}
