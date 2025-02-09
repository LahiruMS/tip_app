import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../../../components/common/core/buttons/rounded_text_button/reusable_button.dart';
import '../../../components/common/core/new_appbar.dart';

class Portrait extends StatelessWidget {
  const Portrait({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CustomAppBarRow(),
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
        SizedBox(
          height: Platform.isIOS && MediaQuery.of(context).size.height > 800
              ? 330
              : 349,
        ),
        ReusableNextButton(
          title: "Back to Home",
          onPressed: () {
            // Navigate to the home screen
            Navigator.pushNamed(context, '/home');
          },
        ),
        SizedBox(height: 32),
      ],
    );
  }
}
