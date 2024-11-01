import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:tipapp/components/common/core/core.dart';
import 'package:tipapp/constants/constants.dart';
import 'package:tipapp/state/notification/notification_bloc.dart';

import 'mobile/mobile.dart';

class Notifications extends StatefulWidget {
  const Notifications({super.key});

  @override
  State<Notifications> createState() => _NotificationsState();
}

class _NotificationsState extends State<Notifications> {
  @override
  void initState() {
    context.read<NotificationBloc>().state.pagingController.refresh();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: RefreshIndicator(
        onRefresh: () async => context.read<NotificationBloc>().state.pagingController.refresh(),
        child: CustomScrollView(
          slivers: [
            CustomAppBar(
              onBackPress: Navigator.of(context).pop,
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
