import 'package:flutter/material.dart';
import 'package:tipapp/components/common/common.dart';

class DateInput extends StatelessWidget {
  final TextEditingController? controller;
  final String? initial;
  final Function(String)? onDateSelect;
  final String placeholder;
  final String? hint;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final bool readOnly;
  final FloatingLabelBehavior? floatingLabelBehavior;
  final String? Function(String?)? validator;
  const DateInput({super.key, this.initial, this.controller, this.onDateSelect, required this.placeholder, this.hint, this.prefixIcon, this.suffixIcon, this.readOnly = false, this.floatingLabelBehavior, this.validator});

  @override
  Widget build(BuildContext context) {
    return CustomInput(
      controller: controller,
      placeholder: placeholder,
      hint: hint,
      prefixIcon: prefixIcon,
      suffixIcon: suffixIcon,
      onTap: () {
        String? date = initial;
        if (date != null && date.isNotEmpty && date.split("-").first.length != 4) {
          date = date.split("-").reversed.join("-");
        }
        showDatePicker(
          context: context,
          initialDate: date == null || date.isEmpty ? DateTime.now() : DateTime.parse(date),
          firstDate: DateTime(1800),
          lastDate: DateTime(2500),
        ).then((date) {
          if (date != null) {
            final parsed = date.toString().substring(0, 10);
            onDateSelect?.call(parsed);
            if (controller != null) {
              controller!.text = parsed;
            }
          }
        });
      },
      readOnly: readOnly,
      floatingLabelBehavior: floatingLabelBehavior,
    );
  }
}
