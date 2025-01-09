import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:tipapp/components/common/branding.dart';

import '../../../components/common/core/buttons/rounded_text_button/reusable_button.dart';
import '../../../components/common/core/new_appbar.dart';

class Portrait extends StatelessWidget {
  const Portrait({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Branding(),
        SizedBox(height: 30),
        CustomAppBarRow(

        ),
        SizedBox(height: 55),
        CircleAvatar(
          backgroundColor: Color(0xff14A823),
          radius: 55,
          child: SvgPicture.asset("assets/images/svg/check-mark.svg"),
        ),
        SizedBox(height: 47),
        Text(
          "Thank You!",
          style: TextStyle(
            fontSize: 25,
            fontWeight: FontWeight.w800,
          ),
        ),
        SizedBox(height: 349),
        ReusableNextButton(
          title: "Back to Home",
          onPressed: () {
            // Navigate to the home screen
            Navigator.pushNamed(context, '/home');
          },
        ),

      ],
    );
  }
}
