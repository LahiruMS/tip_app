import 'package:flutter/material.dart';
import 'package:tipapp/widgets/myProfile/text_field_widget.dart';

class CardDetailsInput extends StatelessWidget {
  final TextEditingController cardHolderNameController;
  final TextEditingController cardNumberController;
  final TextEditingController expiryDateController;
  final TextEditingController cvvController;
  final TextEditingController cardNicknameController;

  const CardDetailsInput({
    super.key,
    required this.cardHolderNameController,
    required this.cardNumberController,
    required this.expiryDateController,
    required this.cvvController,
    required this.cardNicknameController,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CustomTextField(
          'Card Holder Name',
          cardHolderNameController,
          readOnly: false,
        ),
        const SizedBox(height: 10),
        CustomTextField(
          'Card Number',
          cardNumberController,
          readOnly: false,
        ),
        const SizedBox(height: 10),
        Row(
          children: [
            Expanded(
              child: CustomTextField(
                'Expire Date',
                expiryDateController,
                readOnly: false,
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: CustomTextField(
                'CVV',
                cvvController,
                readOnly: false,
              ),
            ),
          ],
        ),
        const SizedBox(height: 10),
        CustomTextField(
          'Card Nickname',
          cardNicknameController,
          readOnly: false,
        ),
      ],
    );
  }
}
