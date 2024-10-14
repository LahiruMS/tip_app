import 'package:flutter/material.dart';
import 'package:abc/config/themes/themes.dart';

final inputDecoration = InputDecoration(
  enabledBorder: OutlineInputBorder(
    borderRadius: BorderRadius.circular(8),
    borderSide: BorderSide(
      width: 0.5,
      color: AppColors.grayUltraLight.withOpacity(0.4),
    ),
  ),
  focusedBorder: OutlineInputBorder(
    borderRadius: BorderRadius.circular(8),
    borderSide: BorderSide(
      width: 0.5,
      color: AppColors.grayUltraLight.withOpacity(0.7),
    ),
  ),
  prefixIconConstraints: const BoxConstraints(minWidth: 50),
  suffixIconConstraints: const BoxConstraints(minWidth: 50),
  floatingLabelBehavior: FloatingLabelBehavior.never,
);

class CustomInput extends StatelessWidget {
  final TextEditingController? controller;
  final String placeholder;
  final bool? obscureText;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final EdgeInsetsGeometry? padding;
  final dynamic onChange;

  const CustomInput(
      {super.key, required this.placeholder, this.controller, this.obscureText, this.prefixIcon, this.suffixIcon, this.padding, this.onChange});

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      obscureText: obscureText ?? false,
      onChanged: onChange ?? () {},
      decoration: inputDecoration.copyWith(
        prefixIcon: prefixIcon,
        suffixIcon: suffixIcon,
        labelText: placeholder,
        labelStyle: Theme.of(context).textTheme.bodyMediumGray,
        hintText: placeholder,
        hintStyle: Theme.of(context).textTheme.bodyMediumGray,
        contentPadding: padding ?? const EdgeInsets.all(20.0),
      ),
      style: Theme.of(context).textTheme.bodyDarkGray,
    );
  }
}
