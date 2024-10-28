import 'package:flutter/material.dart';
import 'package:tipapp/components/auth/role_selection/role_selection.dart';
import 'package:tipapp/components/common/branding.dart';
import 'package:tipapp/constants/constants.dart';

class Portrait extends StatelessWidget {
  const Portrait({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: universalPadding),
          width: MediaQuery.of(context).size.width,
          child: const Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Branding(),
              SizedBox(height: 30),
              PageTitle(),
              SizedBox(height: 40),
              Selector(),
              SizedBox(height: universalPadding),
            ],
          ),
        ),
      ],
    );
  }
}
