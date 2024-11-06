import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:tipapp/components/common/core/core.dart';
import 'package:tipapp/constants/constants.dart';
import 'package:tipapp/state/auth/auth_bloc.dart';
import 'package:tipapp/state/profile/profile_bloc.dart';

import 'mobile/mobile.dart';
import 'tablet/tablet.dart';

class Profile extends StatefulWidget {
  const Profile({super.key});

  @override
  State<Profile> createState() => _ProfileState();
}

class _ProfileState extends State<Profile> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      BlocProvider.of<AuthBloc>(context).add(RefreshUser(context));
      BlocProvider.of<ProfileBloc>(context).add(const ToggleEditMode(editMode: false));
    });
  }

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      onRefresh: () async {
        BlocProvider.of<AuthBloc>(context).add(RefreshUser(context));
      },
      child: BlocListener<AuthBloc, AuthState>(
        listenWhen: (previous, current) => previous.currentUser != current.currentUser,
        listener: (context, state) {
          BlocProvider.of<ProfileBloc>(context).add(SyncCurrentUserDetails());
        },
        child: CustomScrollView(
          slivers: [
            SliverList(
              delegate: SliverChildListDelegate(
                [
                  Padding(
                      padding: const EdgeInsets.symmetric(horizontal: universalPadding),
                      child: ResponsiveSizer(
                        builder: (context, orientation, screenType) {
                          return const Mobile(); // TODO: Change to the lines below to switch between mobile and tablet layouts
                          // if (screenType == ScreenType.mobile) return const Mobile();
                          // return const Tablet();
                        },
                      ))
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
