import 'package:flutter/material.dart';
import 'package:tipapp/components/tip_balance/tip_balance.dart';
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
        Balance(),
        SizedBox(height: 30),
        InfiniteScrollView()
      ],
    );
  }
}
