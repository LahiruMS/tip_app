import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../components/common/core/buttons/rounded_text_button/reusable_button.dart';
import '../../../components/common/core/new_appbar.dart';
import '../../../components/qr_post_scan/profile_image.dart';
import '../../../components/tip_and_review/rating.dart';
import '../../../components/tip_and_review/review_input.dart';
import '../../../state/tip/tip_bloc.dart';

class Portrait extends StatelessWidget {
  const Portrait({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<TipBloc, TipState>(
      buildWhen: (previous, current) =>
          previous.reviewController != current.reviewController ||
          previous.reviewImageUrl != current.reviewImageUrl,
      builder: (context, tipState) {
        bool isImageSelected = tipState.reviewImageUrl != null &&
            tipState.reviewImageUrl!.isNotEmpty;

        return Scaffold(
          backgroundColor: Colors.white,
          appBar: const PreferredSize(
            preferredSize: Size.fromHeight(140), // Set the height of the AppBar
            child: CustomAppBarRow(),
          ),
          body: const SingleChildScrollView(
            child: Column(
              children: [
                SizedBox(height: 30),
                ProfileImage(),
                SizedBox(height: 35),
                Rating(),
                SizedBox(height: 35),
                ReviewInput(), // Keep ReviewInput inside the scrollable body
                // SizedBox(height: 10), // Add space for the next button
              ],
            ),
          ),
          bottomNavigationBar: Padding(
            padding: const EdgeInsets.only(
              bottom: 42.0,
            ), // Add padding for the button
            child: ReusableNextButton(
              onPressed: () {
                // Dispatch the OnNextButtonPressed event
                context
                    .read<TipBloc>()
                    .add(OnNextButtonPressed(context: context));
              },
            ),
          ),
        );
      },
    );
  }
}
