import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:tipapp/components/common/core/core.dart';
import 'package:tipapp/components/home/role_switch_sheet/role_switch_sheet.dart';
import 'package:tipapp/constants/constants.dart';
import 'package:tipapp/state/auth/auth_bloc.dart';
import 'package:tipapp/state/notification/notification_bloc.dart';

import 'mobile/mobile.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  @override
  void initState() {
    BlocProvider.of<NotificationBloc>(context).add(const FetchNotifications());
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: RefreshIndicator(
        onRefresh: () async {
          context.read<AuthBloc>().add(RefreshUser(context));
          context.read<NotificationBloc>().add(FetchNotifications());
        },
        child: CustomScrollView(
          slivers: [
            const CustomAppBar(
              actions: [
                IconButton(
                  icon: Icon(Icons.repeat_on_rounded, size: 30.0, color: Colors.black),
                  onPressed: openRoleSwitchSheet,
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
                  )
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
