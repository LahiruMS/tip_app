import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:tipapp/components/common/core/core.dart';
import 'package:tipapp/components/home/home.dart';
import 'package:tipapp/config/themes/colors.dart';
import 'package:tipapp/constants/constants.dart';
import 'package:tipapp/screens/how_it_works/how_it_works.dart';
import 'package:tipapp/screens/notifications/notifications.dart';
import 'package:tipapp/screens/profile/profile.dart';
import 'package:tipapp/state/auth/auth_bloc.dart';
import 'package:tipapp/state/notification/notification_bloc.dart';
import 'package:tipapp/utils/size.dart';

import 'mobile/mobile.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  int tabIndex = 0;
  bool tabListenerRegistered = false;

  @override
  void initState() {
    BlocProvider.of<NotificationBloc>(context).add(const FetchNotifications());
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 5,
      initialIndex: tabIndex,
      child: Builder(builder: (context) {
        if (!tabListenerRegistered) {
          DefaultTabController.of(context).addListener(() {
            setState(() {
              tabIndex = DefaultTabController.of(context).index;
            });
          });
          tabListenerRegistered = true;
        }
        return Scaffold(
          body: Stack(
            children: [
              if (tabIndex == 0) Positioned(
                bottom: 0,
                child: Container(
                  decoration: const BoxDecoration(
                    color: AppColors.primary,
                    borderRadius: BorderRadius.only(topLeft: Radius.circular(20), topRight: Radius.circular(20)),
                  ),
                  height: screenHeight * 0.4,
                  width: screenWidth,
                ),
              ),
              NestedScrollView(
                headerSliverBuilder: (context, innerBoxIsScrolled) => [
                  CustomAppBar(
                    actions: actionsForCurrentTab(tabIndex),
                  )
                ],
                body: TabBarView(
                  physics: const NeverScrollableScrollPhysics(),
                  children: [
                    RefreshIndicator(
                      onRefresh: () async {
                        context.read<AuthBloc>().add(RefreshUser(context));
                        context.read<NotificationBloc>().add(const FetchNotifications());
                      },
                      child: CustomScrollView(
                        slivers: [
                          SliverList(
                            delegate: SliverChildListDelegate(
                              [
                                Padding(
                                  padding: const EdgeInsets.symmetric(horizontal: universalPadding),
                                  child: ResponsiveSizer(builder: (context, orientation, screenType) {
                                    return const Mobile(); // TODO: Change to the lines below to switch between mobile and tablet layouts
                                    // if (screenType == ScreenType.mobile) return const Mobile();
                                    // return const Tablet();
                                  }),
                                )
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    const Notifications(),
                    const HowItWorks(),
                    const Profile(),
                    Container(),
                  ],
                ),
              ),
            ],
          ),
          bottomNavigationBar: BottomAppBar(
            color: AppColors.primary,
            child: CustomTabBar(currentTabIndex: tabIndex),
          ),
        );
      }),
    );
  }
}
