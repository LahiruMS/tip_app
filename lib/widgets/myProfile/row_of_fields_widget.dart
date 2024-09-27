import 'package:flutter/material.dart';
import 'package:tipapp/widgets/myProfile/text_field_widget.dart';

class RowOfFields extends StatelessWidget {
  final String label1;
  final TextEditingController controller1;
  final String label2;
  final TextEditingController controller2;
  final bool readOnly;
  final String? Function(String?)? validator1;
  final String? Function(String?)? validator2;
  final dynamic keyboardType;

  const RowOfFields({
    required this.label1,
    required this.controller1,
    required this.label2,
    required this.controller2,
    required this.readOnly,
    this.validator1,
    this.validator2,
    this.keyboardType,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final verticalSpacing = MediaQuery.of(context).size.height * 0.005;

    Widget buildField(
        String label, TextEditingController controller, validator, keyboardType) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: const TextStyle(
              fontSize: 15.0,
              color: Color.fromARGB(255, 111, 111, 111),
              fontWeight: FontWeight.w100,
            ),
          ),
          SizedBox(height: verticalSpacing),
          if (readOnly)
            Text(
              controller.text.isNotEmpty ? controller.text : "Not provided yet",
              style: TextStyle(
                fontSize: controller.text.isNotEmpty ? 15 : 12,
                fontWeight: FontWeight.bold,
                color: controller.text.isNotEmpty ? Colors.black : Colors.grey,
              ),
            )
          else
            CustomTextField(
              label,
              controller,
              readOnly: readOnly,
              validator: validator,
              keyboardType: keyboardType,
            ),
        ],
      );
    }

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: buildField(label1, controller1, validator1, keyboardType),
        ),
        SizedBox(width: screenWidth * 0.02),
        Expanded(
          child: buildField(label2, controller2, validator2, keyboardType),
        ),
      ],
    );
  }
}
