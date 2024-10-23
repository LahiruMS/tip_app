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
  final bool? loading;

  const RoundedTextButton(this.text,
      {super.key, required this.onPressed, this.color = AppColors.primary, this.padding, this.borderRadius, this.textColor = Colors.white, this.prefixIcon, this.loading = false});

  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: onPressed,
      style: ButtonStyle(
        backgroundColor: WidgetStateProperty.all(color),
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
          if (loading! || prefixIcon != null)
            Padding(
              padding: const EdgeInsets.only(right: 8),
              child: loading!
                  ? SizedBox(
                      height: 20,
                      width: 20,
                      child: CircularProgressIndicator(
                        valueColor: AlwaysStoppedAnimation<Color>(textColor!),
                      ),
                    )
                  : Icon(
                      prefixIcon,
                      size: 20,
                      color: textColor,
                    ),
            ),
          Text(text, style: Theme.of(context).textTheme.titleMedium!.copyWith(color: textColor)),
        ],
      ),
    );
  }
}
