import 'package:flutter/material.dart';

class TextCenter extends StatelessWidget {
  final String text1;
  final String text2;

  const TextCenter({super.key, required this.text1, required this.text2});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(text1, style: TextStyle(fontSize: 28, fontWeight: .w900)),
        Text(text2, style: TextStyle(fontWeight: .w600)),
      ],
    );
  }
}
