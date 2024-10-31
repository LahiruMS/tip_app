import 'package:flutter/material.dart';
import 'package:tipapp/components/about_us/about_us.dart';
import 'package:tipapp/components/common/branding.dart';

class Portrait extends StatelessWidget {
  const Portrait({super.key});

  @override
  Widget build(BuildContext context) {
    return const Column(
      children: [
        Branding(),
        SizedBox(height: 30),
        PageTitle(),
        SizedBox(height: 30),
        Content(),
      ],
    );
  }
}
