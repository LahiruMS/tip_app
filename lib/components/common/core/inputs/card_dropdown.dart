import 'package:flutter/material.dart';
import 'package:tipapp/config/themes/themes.dart';

class CardDropdown extends StatelessWidget {
  final String? value;
  final String placeholder;
  final List<dynamic> items;
  final Widget? prefixIcon;
  final EdgeInsetsGeometry? padding;
  final EdgeInsetsGeometry? cardPadding;
  final BorderRadius? borderRadius;
  final dynamic onChange;

  const CardDropdown({
    super.key,
    required this.placeholder,
    this.value,
    required this.items,
    this.prefixIcon,
    this.padding,
    this.cardPadding,
    this.onChange,
    this.borderRadius,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: cardPadding ?? const EdgeInsets.all(17),
      decoration: BoxDecoration(
        borderRadius: borderRadius ?? BorderRadius.circular(12),
        border: Border.all(color: AppColors.divider),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(placeholder, style: Theme.of(context).textTheme.subHeadlineMediumGray),
          const SizedBox(height: 10),
          InputDecorator(
            decoration: InputDecoration(
              enabledBorder: const OutlineInputBorder(
                borderSide: BorderSide(width: 0, color: Colors.transparent),
              ),
              focusedBorder: const OutlineInputBorder(
                borderSide: BorderSide(width: 0, color: Colors.transparent),
              ),
              prefixIcon: prefixIcon,
              prefixIconConstraints: const BoxConstraints(minWidth: 20),
              contentPadding: padding ?? EdgeInsets.zero,
              isDense: true,
            ),
            child: DropdownButtonHideUnderline(
              child: DropdownButton(
                value: value,
                onChanged: onChange ?? () {},
                items: items.map((dynamic item) {
                  dynamic value = item;
                  dynamic label = item;
                  if (value.runtimeType != String) {
                    value = item["value"];
                    label = item["label"];
                  }
                  return DropdownMenuItem<String>(
                    value: value,
                    child: Text(label, style: Theme.of(context).textTheme.bodyDarkGray),
                  );
                }).toList(),
                style: Theme.of(context).textTheme.bodyDarkGray,
                hint: Text(placeholder, style: Theme.of(context).textTheme.bodyMediumGray),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
