import 'package:flutter/material.dart';

class CustomTextField extends StatefulWidget {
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
  _CustomTextFieldState createState() => _CustomTextFieldState();
}

class _CustomTextFieldState extends State<CustomTextField> {
  bool _isExpanded = false; // To control the expanded state of the text

  @override
  Widget build(BuildContext context) {
    return widget.readOnly
        ? Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Read-only mode with Read More and Read Less functionality
              Text(
                _isExpanded
                    ? widget.controller.text // Show full text
                    : _getTruncatedText(
                        widget.controller.text), // Truncated text
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 15.0, // Adjust font size as needed
                ),
              ),

              // Button to toggle Read More/Read Less
              if (widget.controller.text.length > 100)
                TextButton(
                  onPressed: () {
                    setState(() {
                      _isExpanded = !_isExpanded; // Toggle expanded state
                    });
                  },
                  child: Text(
                    _isExpanded ? 'Read Less' : 'Read More',
                    style: const TextStyle(color: Colors.blue),
                  ),
                ),
            ],
          )
        : TextFormField(
            keyboardType: widget.keyboardType,
            validator: widget.validator,
            cursorColor: Colors.black,
            controller: widget.controller,
            readOnly: widget.labelText == 'Email' ? true : widget.readOnly,
            maxLength: widget.maxLength,
            textCapitalization: TextCapitalization.sentences,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
            ),
            maxLines: widget.labelText == 'Bio' ? 4 : null,
            decoration: InputDecoration(
              filled: true,
              fillColor: const Color(0xFFFBFCFF),
              floatingLabelBehavior: FloatingLabelBehavior.never,
              labelText: widget.labelText,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10.0),
              ),
              counterText: widget.labelText == 'Bio'
                  ? null
                  : '', // Remove default counter text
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

  // Helper method to get truncated text
  String _getTruncatedText(String text) {
    if (text.length > 100) {
      return '${text.substring(0, 100)}...'; // Truncate text to 100 characters
    } else {
      return text; // Show full text if it's less than 100 characters
    }
  }
}
