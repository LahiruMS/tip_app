import 'package:flutter/material.dart';
import 'package:tipapp/components/tip_balance/tip_balance.dart';

import '../../../components/common/core/new_appbar.dart';

class Portrait extends StatelessWidget {
  const Portrait({super.key});

  @override
  Widget build(BuildContext context) {
    return const Column(
      children: [
        SizedBox(height: 30),
        CustomAppBarRow(),
        PageTitle(),
        SizedBox(height: 30),
        Balance(),
        SizedBox(height: 30),
        InfiniteScrollView()
      ],
    );
  }
}
