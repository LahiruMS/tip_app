import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class DatePickerField extends StatelessWidget {
  final TextEditingController controller;
  final String labelText;
  final IconData icon;

  const DatePickerField({
    super.key,
    required this.controller,
    required this.labelText,
    required this.icon,
  });

  InputDecoration _buildInputDecoration(String labelText, IconData iconData) {
    return InputDecoration(
      labelText: labelText,
      labelStyle: const TextStyle(color: Color.fromARGB(255, 150, 145, 145)),
      floatingLabelBehavior: FloatingLabelBehavior.never,
      prefixIcon: Icon(
        iconData,
        color: const Color.fromARGB(255, 150, 145, 145),
      ),
      filled: true,
      fillColor: const Color.fromARGB(255, 255, 255, 255),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10.0),
      ),
      enabledBorder: const OutlineInputBorder(
        borderSide: BorderSide(
          color: Color.fromARGB(255, 224, 224, 224),
        ),
        borderRadius: BorderRadius.all(Radius.circular(10.0)),
      ),
      focusedBorder: const OutlineInputBorder(
        borderSide: BorderSide(
          color: Color.fromARGB(255, 0, 0, 0),
        ),
        borderRadius: BorderRadius.all(Radius.circular(10.0)),
      ),
      // contentPadding:
      //     const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
    );
  }

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      decoration: _buildInputDecoration(labelText, icon),
      readOnly: true, // To prevent manual text entry
      validator: (value) {
        if (value == null || value.isEmpty) {
          return 'Birthday is required'; // Validation message
        }
        return null;
      },
      onTap: () async {
        DateTime now = DateTime.now();
        DateTime yesterday = now.subtract(const Duration(days: 1));

        DateTime? pickedDate = await showDatePicker(
          context: context,
          initialDate: yesterday, // Default to yesterday
          firstDate: DateTime(1000), // Allow dates from the year 1000
          lastDate: yesterday, // Prevents selecting today and future dates
          builder: (BuildContext context, Widget? child) {
            return Theme(
              data: ThemeData.light().copyWith(
                primaryColor:
                    Colors.black, // Color of the header and selected date
                hintColor: Colors.black, // Color of the date selection

                dialogBackgroundColor:
                    Colors.white, // Background color of the dialog
                buttonTheme: const ButtonThemeData(
                  buttonColor: Colors.black, // Background color of buttons
                  textTheme: ButtonTextTheme.primary, // Text color of buttons
                ),
                textButtonTheme: TextButtonThemeData(
                  style: TextButton.styleFrom(
                    foregroundColor:
                        Colors.black, // Color of the 'OK' and 'Cancel' text
                  ),
                ),
                colorScheme: const ColorScheme.light(primary: Colors.black),
              ),
              child: child!,
            );
          },
        );

        if (pickedDate != null) {
          String formattedDate = DateFormat('yyyy-MM-dd').format(pickedDate);
          controller.text = formattedDate;
        }
      },
    );
  }
}
