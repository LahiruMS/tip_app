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
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocProvider(
        create: (context) => ProfileBloc()..add(SyncCurrentUserDetails()),
        child: BlocListener<AuthBloc, AuthState>(
          listener: (context, state) => context.read<ProfileBloc>().add(SyncCurrentUserDetails()),
          child: Builder(
            builder: (context) {
              return RefreshIndicator(
                onRefresh: () async => context.read<AuthBloc>().add(RefreshUser(context)),
                child: CustomScrollView(
                  slivers: [
                    CustomAppBar(
                      onBackPress: () {
                        if (context.read<ProfileBloc>().state.editMode) {
                          context.read<ProfileBloc>().add(ToggleEditMode());
                        } else {
                          Navigator.of(context).pop();
                        }
                      },
                      actions: [
                        BlocBuilder<ProfileBloc, ProfileState>(
                          builder: (context, state) {
                            if (state.editMode) {
                              return const SizedBox();
                            }
                            return GestureDetector(
                              onTap: () => context.read<ProfileBloc>().add(ToggleEditMode()),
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
          ),
        ),
      ),
    );
  }
}
