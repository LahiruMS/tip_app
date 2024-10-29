import 'package:flutter/material.dart';
import 'package:intl_phone_number_input/intl_phone_number_input.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:tipapp/components/common/core/core.dart';
import 'package:tipapp/config/themes/themes.dart';

class PhoneInput extends StatelessWidget {
  final String? value;
  final TextEditingController? controller;
  final String? placeholder;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final bool showFlags;
  final EdgeInsetsGeometry? padding;
  final BorderRadius? borderRadius;
  final Function(PhoneNumber)? onChange;
  final String? Function(String?)? validator;

  const PhoneInput({
    super.key,
    this.controller,
    this.placeholder,
    this.value,
    this.prefixIcon,
    this.suffixIcon,
    this.showFlags = true,
    this.padding,
    this.onChange,
    this.borderRadius,
    this.validator,
  });

  @override
  Widget build(BuildContext context) {
    return InternationalPhoneNumberInput(
      onInputChanged: onChange,
      selectorConfig: SelectorConfig(
        selectorType: PhoneInputSelectorType.BOTTOM_SHEET,
        setSelectorButtonAsPrefixIcon: true,
        leadingPadding: 14,
        trailingSpace: false,
        showFlags: showFlags,
      ),
      ignoreBlank: false,
      autoValidateMode: AutovalidateMode.disabled,
      selectorTextStyle: Theme.of(context).textTheme.bodyLarge,
      initialValue: PhoneNumber(isoCode: 'LK', phoneNumber: value ?? '', dialCode: '+94'),
      textFieldController: controller,
      formatInput: true,
      keyboardType: const TextInputType.numberWithOptions(signed: true, decimal: true),
      inputDecoration: inputDecoration.copyWith(
        prefixIcon: prefixIcon,
        suffixIcon: suffixIcon,
        labelText: placeholder,
        labelStyle: Theme.of(context).textTheme.bodyLargePlaceholder,
        hintText: placeholder,
        hintStyle: Theme.of(context).textTheme.bodyLargePlaceholder,
        fillColor: AppColors.inputBackground,
        filled: true,
        contentPadding: padding ?? const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
      ),
      searchBoxDecoration: InputDecoration(
        contentPadding: const EdgeInsets.symmetric(horizontal: 8),
        hintStyle: Theme.of(context).textTheme.bodyLargePlaceholder,
        hintText: AppLocalizations.of(context)!.searchByCountryNameOrDialCode,
      ),
      textStyle: Theme.of(context).textTheme.bodyLarge,
      validator: validator,
    );
  }
}
