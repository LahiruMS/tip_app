import 'package:flutter/material.dart';
import 'package:intl_phone_number_input/intl_phone_number_input.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:abc/config/themes/themes.dart';

class CardPhoneInput extends StatelessWidget {
  final String? value;
  final TextEditingController? controller;
  final String label;
  final String? placeholder;
  final Widget? prefixIcon;
  final EdgeInsetsGeometry? padding;
  final EdgeInsetsGeometry? cardPadding;
  final BorderRadius? borderRadius;
  final dynamic onChange;

  const CardPhoneInput({
    super.key,
    this.controller,
    required this.label,
    this.placeholder,
    this.value,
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
          Text(label, style: Theme.of(context).textTheme.subHeadlineMediumGray),
          const SizedBox(height: 10),
          InternationalPhoneNumberInput(
            onInputChanged: (PhoneNumber number) {},
            selectorConfig: const SelectorConfig(selectorType: PhoneInputSelectorType.BOTTOM_SHEET, setSelectorButtonAsPrefixIcon: true),
            ignoreBlank: false,
            autoValidateMode: AutovalidateMode.disabled,
            selectorTextStyle: const TextStyle(color: Colors.black),
            initialValue: PhoneNumber(isoCode: 'LK', phoneNumber: value ?? '', dialCode: '+94'),
            textFieldController: controller,
            formatInput: true,
            keyboardType: const TextInputType.numberWithOptions(signed: true, decimal: true),
            inputDecoration: InputDecoration(
              enabledBorder: const OutlineInputBorder(borderSide: BorderSide(width: 0, color: Colors.transparent)),
              focusedBorder: const OutlineInputBorder(borderSide: BorderSide(width: 0, color: Colors.transparent)),
              prefixIcon: prefixIcon,
              prefixIconConstraints: const BoxConstraints(minWidth: 20),
              suffixIconConstraints: const BoxConstraints(minWidth: 20),
              contentPadding: padding ?? EdgeInsets.zero,
              isDense: true,
              hintText: placeholder ?? label,
            ),
            searchBoxDecoration: InputDecoration(contentPadding: const EdgeInsets.symmetric(horizontal: 8), hintStyle: Theme.of(context).textTheme.bodyMediumGray, hintText: AppLocalizations.of(context)!.searchByCountryNameOrDialCode),
          ),
        ],
      ),
    );
  }
}
