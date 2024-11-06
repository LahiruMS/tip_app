import 'package:flutter/material.dart';
import 'package:tipapp/components/home/home.dart';
import 'package:tipapp/constants/constants.dart';
import 'package:tipapp/utils/size.dart';

class Portrait extends StatelessWidget {
  const Portrait({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const Welcome(),
        SizedBox(height: 30 * responsiveScaleFactor),
        const QRAction(),
        SizedBox(height: 40 * responsiveScaleFactor),
        const Row(
          children: [
            Expanded(child: TipAction()),
            SizedBox(width: universalPadding),
            Expanded(child: ReviewAction()),
          ],
        ),
        const SizedBox(height: universalPadding)
      ],
    );
  }
}
