import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:tipapp/components/common/branding.dart';
import 'package:tipapp/components/qr_post_scan/profile_image.dart';

import '../../../components/common/core/buttons/rounded_text_button/reusable_button.dart';
import '../../../components/common/core/buttons/rounded_text_button/rounded_text_button.dart';
import '../../../components/common/core/buttons/rounded_text_button/variants.dart';
import '../../../components/common/core/custom_checkbox.dart';
import '../../../components/common/core/inputs/custom_input.dart';
import '../../../components/common/core/new_appbar.dart';
import '../../../components/tips/tip_section.dart';
import '../../../config/themes/colors.dart';

class Portrait extends StatefulWidget {
  const Portrait({super.key});

  @override
  State<Portrait> createState() => _PortraitState();

}

class _PortraitState extends State<Portrait> {
   bool? _checkBox1 = false;
   bool? _checkBox2 = false;
   bool? _checkBox3 = false;
   bool? _checkBox4 = false;

  @override
  Widget build(BuildContext context) {
    // Check if arguments are passed
    final arguments = ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>? ?? {};

    return Column(
      children: [
        SizedBox(height: 30),
        CustomAppBarRow(),
        // Branding(),
        // SizedBox(height: 68),
        SizedBox(height: 10),
        const Text(
          "Payment",
          style: TextStyle(
              fontWeight: FontWeight.w800,
              fontSize: 20,
              color: AppColors.primary),
        ),
        SizedBox(height: 30),
        Form(child: Column(
          children: [

            CustomCheckboxTile(
              title: "Card",
              value: _checkBox1,
              onChanged: (val){
                setState(() {
                  _checkBox1 = val;
                });
              },
            ),
            SizedBox(height: 6),
            CustomInput(
              hint: "Visa ****6789",
              prefixIcon: SvgPicture.asset(
                "assets/images/svg/Visa.svg",
              ),
            ),
            SizedBox(height: 12),
            CustomInput(
              hint: "David ****7809",
              prefixIcon: SvgPicture.asset(
                "assets/images/svg/Master.svg",
              ),
            ),
            SizedBox(height: 16),
            RoundedTextButton(
              "Add a new card",
              textColor: Colors.grey,
              type: ButtonType.secondary,
              onPressed: (){},
              height: 45,

            ),

            SizedBox(height: 37),

            Row(
              children: [
                Expanded(
                  child: Divider(
                    color: Colors.grey,
                    thickness: 1,
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8.0),
                  child: Text(
                    'OR',
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.black,
                    ),
                  ),
                ),
                Expanded(
                  child: Divider(
                    color: Colors.grey,
                    thickness: 1,
                  ),
                ),
              ],
            ),
            SizedBox(height: 17),
            CustomCheckboxTile(
              title: "Paypal",
              value: _checkBox2,
              onChanged: (val) {
                setState(() {
                  _checkBox2 = val;
                });
              },
            ),
            if (_checkBox2 == true) // Conditional rendering
              SizedBox(height: 10),
            if (_checkBox2 == true)
              CustomInput(
                hint: "David ****7809",
                prefixIcon: SvgPicture.asset(
                  "assets/images/svg/Paypal.svg",
                ),
              ),

            SizedBox(height: 5),
            CustomCheckboxTile(
              title: "Apple Pay",
              value: _checkBox3,
              onChanged: (val){
                setState(() {
                  _checkBox3 = val;
                });
              },
            ),
            SizedBox(height: 5),
            CustomCheckboxTile(
              title: "Samsung Pay",
              value: _checkBox4,
              onChanged: (val){
                setState(() {
                  _checkBox4 = val;
                });
              },
            ),
          ],
        )),

        SizedBox(height: _checkBox2 == true ? 6 : 36),

        ReusableNextButton(
          title: "Proceed",
        ),
        SizedBox(height: 32),
        // Rating(),
        // SizedBox(height: 30),
        // TipSection(),
        // SizedBox(height: 50),
        // ReusableNextButton(),
        // TipSection(),
      ],
    );
  }
}
