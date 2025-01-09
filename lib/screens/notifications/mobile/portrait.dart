import 'package:flutter/material.dart';
import 'package:tipapp/components/notifications/notifications.dart';

import '../../../components/common/core/new_appbar2.dart';

class Portrait extends StatelessWidget {
  const Portrait({super.key});

  @override
  Widget build(BuildContext context) {
    return const Column(
      children: [
        SizedBox(height: 30),
        CustomAppBarRow2(),
        SizedBox(height: 30),
        PageTitle(),
        SizedBox(height: 30),
        InfiniteScrollView(),
        SizedBox(height: 30),
      ],
    );
  }
}
