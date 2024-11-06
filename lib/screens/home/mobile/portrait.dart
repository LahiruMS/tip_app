import 'package:flutter/material.dart';
import 'package:tipapp/components/home/home.dart';
import 'package:tipapp/constants/constants.dart';
import 'package:tipapp/routes/routes.dart';

class Portrait extends StatelessWidget {
  const Portrait({super.key});

  @override
  Widget build(BuildContext context) {
    return const Column(
      children: [
        Welcome(),
        SizedBox(height: 22),
        QRAction(),
        SizedBox(height: 30),
        Row(
          children: [
            Expanded(child: TipAction()),
            SizedBox(width: universalPadding),
            Expanded(child: ReviewAction()),
          ],
        ),
        SizedBox(height: universalPadding)
      ],
    );
  }
}
