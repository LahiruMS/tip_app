import 'package:flutter/material.dart';
import 'package:tipapp/widgets/myProfile/text_field_widget.dart';

class RowOfFields extends StatelessWidget {
  final String label1;
  final TextEditingController controller1;
  final String label2;
  final TextEditingController controller2;
  final bool readOnly;

  const RowOfFields({
    required this.label1,
    required this.controller1,
    required this.label2,
    required this.controller2,
    required this.readOnly,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final verticalSpacing =
        MediaQuery.of(context).size.height * 0.01; // Adjust spacing as needed

    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label1,
                style: const TextStyle(
                  fontSize: 15.0,
                  color: Color.fromARGB(255, 111, 111, 111),
                  fontWeight: FontWeight.w100,
                ),
              ),
              SizedBox(height: verticalSpacing),
              readOnly
                  ? Text(
                      controller1.text, // Display text when readOnly
                      style: const TextStyle(
                        fontSize: 15.0,
                        fontWeight: FontWeight.bold,
                      ),
                    )
                  : CustomTextField(
                      label1,
                      controller1,
                      readOnly: readOnly,
                    ),
            ],
          ),
        ),
        SizedBox(width: screenWidth * 0.02),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label2,
                style: const TextStyle(
                  fontSize: 15.0,
                  color: Color.fromARGB(255, 111, 111, 111),
                  fontWeight: FontWeight.w100,
                ),
              ),
              SizedBox(height: verticalSpacing),
              readOnly
                  ? Text(
                      controller2.text, // Display text when readOnly
                      style: const TextStyle(
                        fontSize: 15.0,
                        fontWeight: FontWeight.bold,
                      ),
                    )
                  : CustomTextField(
                      label2,
                      controller2,
                      readOnly: readOnly,
                    ),
            ],
          ),
        ),
      ],
    );
  }
}
