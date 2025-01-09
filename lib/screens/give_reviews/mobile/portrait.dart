import 'package:flutter/material.dart';

import '../../../components/common/core/new_appbar.dart';
import '../../../components/qr_post_scan/profile_image.dart';
import '../../../components/tip_and_review/rating.dart';
import '../../../components/tip_and_review/review_input.dart';

class Portrait extends StatelessWidget {
  const Portrait({super.key});

  @override
  Widget build(BuildContext context) {
    return const Column(
      children: [
        SizedBox(height: 30),
        CustomAppBarRow(),
        ProfileImage(),
        SizedBox(height: 35),
        Rating(),
        SizedBox(height: 35),
        ReviewInput(),
      ],
    );
  }
}
