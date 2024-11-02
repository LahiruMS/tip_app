import 'package:flutter/material.dart';
import 'package:tipapp/components/reviews/tipper/tipper.dart';
import 'package:tipapp/components/common/branding.dart';
import 'package:tipapp/constants/constants.dart';

class Tipper extends StatelessWidget {
  const Tipper({super.key});

  @override
  Widget build(BuildContext context) {
    return const Column(
      children: [
        Branding(),
        SizedBox(height: 30),
        PageTitle(),
        SizedBox(height: 30),
        InfiniteScrollView(),
        SizedBox(height: universalPadding),
      ],
    );
  }
}
