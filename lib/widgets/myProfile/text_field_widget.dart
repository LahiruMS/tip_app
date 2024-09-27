import 'package:flutter/material.dart';

class CustomTextField extends StatelessWidget {
  final String labelText;
  final TextEditingController controller;
  final bool readOnly;
  final dynamic validator;
  final dynamic keyboardType;
  final int maxLength;

  const CustomTextField(
    this.labelText,
    this.controller, {
    this.readOnly = false,
    this.validator,
    this.keyboardType,
    this.maxLength = 100,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return readOnly
        ? Container(
            child: Text(
              controller.text,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                // fontFamily: 'Poppins',
                fontSize: 15.0, // Adjust font size as needed
              ),
            ),
          )
        : TextFormField(
            keyboardType: keyboardType,
            validator: validator,
            cursorColor: Colors.black,
            controller: controller,
            readOnly: labelText == 'Email' ? true : readOnly,
            maxLength: maxLength,
            textCapitalization: TextCapitalization.sentences,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
            ),
            decoration: InputDecoration(
              filled: true,
              fillColor: const Color(0xFFFBFCFF),
              floatingLabelBehavior: FloatingLabelBehavior.never,
              labelText: labelText,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10.0),
              ),
              counterText: labelText == 'Bio' ? null : '',  // Remove default counter text
              focusedBorder: OutlineInputBorder(
                borderSide: const BorderSide(
                  color: Color.fromARGB(
                      255, 0, 0, 0), // Set the focused border color
                ),
                borderRadius: BorderRadius.circular(10.0),
              ),
              enabledBorder: OutlineInputBorder(
                borderSide: const BorderSide(
                  color: Color.fromARGB(
                      255, 198, 195, 195), // Set the enabled border color
                ),
                borderRadius: BorderRadius.circular(10.0),
              ),
              errorMaxLines: 3,
            ),
          );
  }
}
