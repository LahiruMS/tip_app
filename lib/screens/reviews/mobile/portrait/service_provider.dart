import 'package:flutter/material.dart';
import 'package:tipapp/components/reviews/service_provider/service_provider.dart';
import 'package:tipapp/constants/constants.dart';

import '../../../../components/common/core/new_appbar.dart';

class ServiceProvider extends StatelessWidget {
  const ServiceProvider({super.key});

  @override
  Widget build(BuildContext context) {
    return const Column(
      children: [
        SizedBox(height: 30),
        CustomAppBarRow(),
        PageTitle(),
        SizedBox(height: 30),
        Summary(),
        SizedBox(height: 15),
        Distribution(),
        SizedBox(height: 15),
        Divider(),
        SizedBox(height: 15),
        InfiniteScrollView(),
        SizedBox(height: universalPadding),
      ],
    );
  }
}
