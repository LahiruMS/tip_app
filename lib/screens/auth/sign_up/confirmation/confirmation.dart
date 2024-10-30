import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:tipapp/components/common/core/core.dart';
import 'package:tipapp/config/themes/themes.dart';
import 'package:tipapp/constants/constants.dart';
import 'package:tipapp/state/auth/sign_up/sign_up_bloc.dart';

import 'mobile/mobile.dart';
import 'tablet/tablet.dart';

class SignUpConfirmation extends StatelessWidget {
  const SignUpConfirmation({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          CustomAppBar(
            onBackPress: () {
              if (context.read<SignUpBloc>().state.editMode) {
                context.read<SignUpBloc>().add(ToggleEditMode());
              } else {
                Navigator.of(context).pop();
              }
            },
            actions: [
              BlocBuilder<SignUpBloc, SignUpState>(
                builder: (context, state) {
                  if (state.editMode) {
                    return const SizedBox();
                  }
                  return GestureDetector(
                    onTap: () => context.read<SignUpBloc>().add(ToggleEditMode()),
                    child: Text(
                      AppLocalizations.of(context)!.edit,
                      style: Theme.of(context).textTheme.titleLarge!.copyWith(fontWeight: FontWeight.w500),
                    ),
                  );
                },
              ),
            ],
          ),
          SliverList(
            delegate: SliverChildListDelegate(
              [
                MediaQuery.removePadding(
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
              ],
            ),
          ),
        ],
      ),
    );
  }
}
