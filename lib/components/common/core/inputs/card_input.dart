import 'package:flutter/material.dart';
import 'package:abc/config/themes/themes.dart';

class CardInput extends StatelessWidget {
  final TextEditingController? controller;
  final String placeholder;
  final bool? obscureText;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final EdgeInsetsGeometry? padding;
  final BorderRadius? borderRadius;
  final dynamic onChange;

  const CardInput({
    super.key,
    required this.placeholder,
    this.controller,
    this.obscureText,
    this.prefixIcon,
    this.suffixIcon,
    this.padding,
    this.onChange,
    this.borderRadius,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(17),
      decoration: BoxDecoration(
        borderRadius: borderRadius ?? BorderRadius.circular(12),
        border: Border.all(color: AppColors.divider),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(placeholder, style: Theme.of(context).textTheme.subHeadlineMediumGray),
          const SizedBox(height: 10),
          TextField(
            controller: controller,
            obscureText: obscureText ?? false,
            onChanged: onChange ?? () {},
            decoration: InputDecoration(
                enabledBorder: const OutlineInputBorder(borderSide: BorderSide(width: 0, color: Colors.transparent)),
                focusedBorder: const OutlineInputBorder(borderSide: BorderSide(width: 0, color: Colors.transparent)),
                prefixIcon: prefixIcon,
                suffixIcon: suffixIcon,
                prefixIconConstraints: const BoxConstraints(minWidth: 20),
                suffixIconConstraints: const BoxConstraints(minWidth: 20),
                contentPadding: padding ?? EdgeInsets.zero,
                isDense: true),
            style: Theme.of(context).textTheme.body,
          ),
        ],
      ),
    );
  }
}
