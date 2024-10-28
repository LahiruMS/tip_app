import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:tipapp/components/common/core/core.dart';
import 'package:tipapp/state/auth/sign_up/sign_up_bloc.dart';

import 'mobile/mobile.dart';
import 'tablet/tablet.dart';

class SignUpConfirmation extends StatelessWidget {
  const SignUpConfirmation({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: CustomScrollView(
        slivers: [
          CustomAppBar(
            onBackPress: Navigator.of(context).pop,
          ),
          SliverList(
            delegate: SliverChildListDelegate(
              [
                BlocProvider(
                  create: (context) => SignUpBloc(),
                  child: MediaQuery.removePadding(
                    context: context,
                    removeTop: true,
                    child: ResponsiveSizer(builder: (context, orientation, screenType) {
                      return const Mobile(); // TODO: Change to the lines below to switch between mobile and tablet layouts
                      // if (screenType == ScreenType.mobile) return const Mobile();
                      // return const Tablet();
                    }),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
