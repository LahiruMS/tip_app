import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class DatePickerField extends StatelessWidget {
  final TextEditingController controller;
  final String labelText;
  final bool readOnly;

  const DatePickerField({
    super.key,
    required this.controller,
    required this.labelText,
    required this.readOnly,
  });

  InputDecoration _buildInputDecoration(String labelText) {
    return InputDecoration(
      filled: true,
      fillColor: const Color(0xFFFBFCFF),
      floatingLabelBehavior: FloatingLabelBehavior.never,
      labelText: labelText,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10.0),
      ),
      counterText: '', // Remove default counter text
      focusedBorder: OutlineInputBorder(
        borderSide: const BorderSide(
          color: Color.fromARGB(255, 0, 0, 0), // Set the focused border color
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
      contentPadding: const EdgeInsets.symmetric(
        horizontal: 16.0,
        vertical: 16.0, // Adjust this to control height
      ),
      suffixIcon: const Icon(
        Icons.calendar_month_outlined, // Calendar icon
        color: Colors.black,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return readOnly
        ? Container(
            child: Text(
              controller.text,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 16.0, // Adjust font size as needed
              ),
            ),
          )
        : TextFormField(
            cursorColor: Colors.black,
            controller: controller,
            readOnly: true, // Prevent manual text entry, only allow tap
            style: const TextStyle(
              fontWeight: FontWeight.bold,
            ),
            decoration: _buildInputDecoration(labelText),
            onTap: () async {
              // Attempt to parse the date from the controller's text
              DateTime? initialDate;
              try {
                initialDate = DateFormat('yyyy-MM-dd').parse(controller.text);
              } catch (e) {
                // Fallback to today if parsing fails
                initialDate = DateTime.now();
              }

              DateTime today = DateTime.now();

              DateTime? pickedDate = await showDatePicker(
                context: context,
                initialDate:
                    initialDate ?? today, // Use parsed date or fallback
                firstDate: DateTime(1000), // Allow dates from year 1000
                lastDate: today, // Allow up to today, but no future dates
                builder: (BuildContext context, Widget? child) {
                  return Theme(
                    data: ThemeData.light().copyWith(
                      primaryColor:
                          Colors.black, // Header and selected date color
                      hintColor: Colors.black, // Date selection color
                      dialogBackgroundColor: Colors.white, // Dialog background
                      buttonTheme: const ButtonThemeData(
                        buttonColor: Colors.black, // Button background
                        textTheme: ButtonTextTheme.primary, // Button text color
                      ),
                      textButtonTheme: TextButtonThemeData(
                        style: TextButton.styleFrom(
                          foregroundColor: Colors.black, // Button text color
                        ),
                      ),
                      colorScheme:
                          const ColorScheme.light(primary: Colors.black),
                    ),
                    child: child!,
                  );
                },
              );

              if (pickedDate != null) {
                String formattedDate =
                    DateFormat('yyyy-MM-dd').format(pickedDate);
                controller.text = formattedDate;
              }
            },
          );
  }
}
