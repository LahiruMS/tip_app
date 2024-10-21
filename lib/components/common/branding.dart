import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class Branding extends StatelessWidget {
  final double width;
  final double height;
  final String imagePath;
  final String? text;
  final TextStyle? textStyle;

  const Branding({
    super.key,
    this.width = 120.0,
    this.height = 120.0,
    this.imagePath = 'assets/images/logo-rounded.png',
    this.text,
    this.textStyle,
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
        Text(
          text ?? AppLocalizations.of(context)!.theTippingApp,
          style: textStyle ?? Theme.of(context).textTheme.titleMedium!.copyWith(fontWeight: FontWeight.bold),
        ),
      ],
    );
  }
}
