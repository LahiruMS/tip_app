import 'package:flutter/material.dart';
import 'package:tipapp/config/themes/themes.dart';
import 'package:tipapp/constants/constants.dart';

class RoundedTextButton extends StatelessWidget {
  final VoidCallback onPressed;
  final String text;
  final Color? color;
  final Color? textColor;
  final EdgeInsetsGeometry? padding;
  final BorderRadius? borderRadius;
  final IconData? prefixIcon;

  const RoundedTextButton(this.text, {super.key, required this.onPressed, this.color, this.padding, this.borderRadius, this.textColor, this.prefixIcon});

  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: onPressed,
      style: ButtonStyle(
        backgroundColor: WidgetStateProperty.all(color ?? AppColors.primary),
        shape: WidgetStateProperty.all<RoundedRectangleBorder>(
          RoundedRectangleBorder(
            borderRadius: borderRadius ?? BorderRadius.circular(12.0),
          ),
        ),
        padding: WidgetStateProperty.all(padding ?? const EdgeInsets.all(universalPadding)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          if (prefixIcon != null)
            Padding(
              padding: const EdgeInsets.only(right: 8),
              child: Icon(
                prefixIcon,
                size: 20,
                color: textColor ?? Colors.white,
              ),
            ),
          Text(text, style: Theme.of(context).textTheme.titleMedium!.copyWith(color: textColor ?? Colors.white)),
        ],
      ),
    );
  }
}
