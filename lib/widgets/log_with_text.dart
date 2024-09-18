import 'package:flutter/material.dart';

class LogoWithText extends StatelessWidget {
  final double width;
  final double height;
  final String imagePath;
  final String text;
  final double fontSize;
  final FontWeight fontWeight;

  const LogoWithText({
    super.key,
    this.width = 120.0,
    this.height = 120.0,
    this.imagePath = 'lib/utils/login/login.png',
    this.text = 'the tipping app',
    this.fontSize = 16.0,
    this.fontWeight = FontWeight.bold,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Image.asset(
          imagePath,
          width: width,
          height: height,
        ),
        const SizedBox(height: 0.0), // Adjust as needed
        Text(
          text,
          style: TextStyle(
            fontSize: fontSize,
            fontWeight: fontWeight,
          ),
        ),
        const SizedBox(height: 30.0), // Adjust as needed
      ],
    );
  }
}
