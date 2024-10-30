import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl_phone_number_input/intl_phone_number_input.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:tipapp/components/common/core/core.dart';
import 'package:tipapp/config/themes/themes.dart';
import 'package:tipapp/state/global/global_bloc.dart';

class PhoneInput extends StatelessWidget {
  final String? value;
  final TextEditingController? controller;
  final String placeholder;
  final String? hint;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final bool showFlags;
  final EdgeInsetsGeometry? padding;
  final BorderRadius? borderRadius;
  final Function(PhoneNumber)? onChange;
  final bool readOnly;
  final FloatingLabelBehavior? floatingLabelBehavior;
  final String? Function(String?)? validator;

  const PhoneInput({
    super.key,
    this.controller,
    required this.placeholder,
    this.hint,
    this.value,
    this.prefixIcon,
    this.suffixIcon,
    this.showFlags = true,
    this.padding,
    this.onChange,
    this.borderRadius,
    this.readOnly = false,
    this.floatingLabelBehavior,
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
        hintText: hint ?? placeholder,
        hintStyle: Theme.of(context).textTheme.bodyLargePlaceholder,
        fillColor: AppColors.inputBackground,
        filled: !readOnly,
        contentPadding: padding ?? EdgeInsets.symmetric(horizontal: readOnly ? 15 : 10, vertical: readOnly ? 2 : 10),
        enabled: !readOnly,
        floatingLabelBehavior: floatingLabelBehavior ?? (readOnly ? FloatingLabelBehavior.always : FloatingLabelBehavior.never),
        floatingLabelStyle: Theme.of(context).textTheme.bodyLargePlaceholder.copyWith(fontSize: 17),
      ),
      searchBoxDecoration: InputDecoration(
        contentPadding: const EdgeInsets.symmetric(horizontal: 8),
        hintStyle: Theme.of(context).textTheme.bodyLargePlaceholder,
        hintText: AppLocalizations.of(context)!.searchByCountryNameOrDialCode,
      ),
      textStyle: Theme.of(context).textTheme.bodyLarge,
      validator: validator,
      isEnabled: !readOnly,
      locale: context.read<GlobalBloc>().state.locale,
    );
  }
}
