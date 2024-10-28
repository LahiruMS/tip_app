import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:tipapp/constants/constants.dart';

import 'variants.dart';

class RoundedTextButton extends StatelessWidget {
  final VoidCallback onPressed;
  final String text;
  final ButtonType type;
  final Color? color;
  final Color? textColor;
  final Color? outlineColor;
  final EdgeInsetsGeometry? padding;
  final BorderRadius? borderRadius;
  final IconData? prefixIcon;
  final bool? loading;
  final bool? disabled;

  const RoundedTextButton(
    this.text, {
    super.key,
    required this.onPressed,
    this.type = ButtonType.primary,
    this.color,
    this.textColor,
    this.outlineColor,
    this.padding,
    this.borderRadius,
    this.prefixIcon,
    this.loading = false,
    this.disabled = false,
  });

  @override
  Widget build(BuildContext context) {
    return OutlinedButton(
      onPressed: !disabled! ? onPressed : null,
      style: ButtonStyle(
        side: WidgetStateProperty.all<BorderSide>(
          BorderSide(
            color: outlineColor ?? color ?? buttonOutlineColor[type]!,
            width: 1.0,
          ),
        ),
        backgroundColor: WidgetStateProperty.all(color ?? buttonColors[type]!),
        shape: WidgetStateProperty.all<RoundedRectangleBorder>(
          RoundedRectangleBorder(
            borderRadius: borderRadius ?? BorderRadius.circular(8.0),
          ),
        ),
        padding: WidgetStateProperty.all(padding ?? const EdgeInsets.all(universalPadding)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          if (loading! || prefixIcon != null)
            Padding(
              padding: const EdgeInsets.only(right: 8),
              child: loading!
                  ? SpinKitFadingCircle(
                      color: textColor ?? buttonTextColor[type]!,
                      size: 20.0,
                    )
                  : Icon(
                      prefixIcon,
                      size: 20,
                      color: textColor ?? buttonTextColor[type]!,
                    ),
            ),
          Text(
            text,
            style: Theme.of(context).textTheme.titleMedium!.copyWith(
                  color: textColor ?? buttonTextColor[type]!,
                  fontWeight: FontWeight.w400,
                ),
          ),
        ],
      ),
    );
  }
}
