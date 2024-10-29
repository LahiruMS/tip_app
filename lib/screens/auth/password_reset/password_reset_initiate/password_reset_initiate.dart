import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:tipapp/components/common/core/core.dart';
import 'package:tipapp/constants/constants.dart';
import 'package:tipapp/state/auth/password_reset/password_reset_bloc.dart';

import 'mobile/mobile.dart';

class ForgotPasswordInitiate extends StatelessWidget {
  const ForgotPasswordInitiate({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          CustomAppBar(
            onBackPress: Navigator.of(context).pop,
          ),
          SliverList(
            delegate: SliverChildListDelegate(
              [
                BlocProvider(
                  create: (context) => PasswordResetBloc(),
                  child: MediaQuery.removePadding(
                    context: context,
                    removeTop: true,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: universalPadding),
                      child: ResponsiveSizer(builder: (context, orientation, screenType) {
                        return const Mobile(); // TODO: Change to the lines below to switch between mobile and tablet layouts
                        // if (screenType == ScreenType.mobile) return const Mobile();
                        // return const Tablet();
                      }),
                    ),
                  ),
                )
              ],
            ),
          ),
        ],
      ),
    );
  }
}
