import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:tipapp/components/home/home.dart';
import 'package:tipapp/config/themes/colors.dart';
import 'package:tipapp/constants/constants.dart';
import 'package:tipapp/screens/how_it_works/how_it_works.dart';
import 'package:tipapp/screens/notifications/notifications.dart';
import 'package:tipapp/screens/profile/profile.dart';
import 'package:tipapp/state/auth/auth_bloc.dart';
import 'package:tipapp/state/notification/notification_bloc.dart';
import 'package:tipapp/utils/size.dart';

import '../../services/user/model/user_role.dart';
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
    final state = context.watch<AuthBloc>().state;

    print('state.activeRole///////////${state.activeRole}');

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
              if (tabIndex == 0)
                if (state.activeRole == UserRole.SERVICE_PROVIDER)
                  Positioned(
                    child: Container(
                      decoration: const BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            Color.fromARGB(255, 56, 6, 7),
                            AppColors.systemRedcolor,
                            AppColors.systemRed,
                          ],
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                        ),
                        borderRadius: BorderRadius.only(
                          bottomLeft: Radius.circular(70),
                          bottomRight: Radius.circular(70),
                        ),
                      ),
                      height: screenHeight * 0.54,
                      width: screenWidth,
                      child: Stack(
                        children: [
                          // First rotated rectangle
                          Positioned(
                            top: -60,
                            right: -330,
                            child: Transform.rotate(
                              angle: -0.6,
                              child: Container(
                                width: 371,
                                height: 367,
                                decoration: BoxDecoration(
                                  color: AppColors.systemBrown,
                                  borderRadius: BorderRadius.circular(8),
                                ),
                              ),
                            ),
                          ),
                          // Second rotated rectangle
                          Positioned(
                            top: -20,
                            right: -330,
                            child: Transform.rotate(
                              angle: -0.6,
                              child: Container(
                                width: 370,
                                height: 367,
                                decoration: BoxDecoration(
                                  color: AppColors.systemRedcolor,
                                  borderRadius: BorderRadius.circular(8),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  )
                else if (state.activeRole == UserRole.TIPPER)
                  Positioned(
                    bottom: 0,
                    child: Container(
                      decoration: const BoxDecoration(
                        color: AppColors.primary,
                        borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(20),
                          topRight: Radius.circular(20),
                        ),
                      ),
                      height: screenHeight * 0.4,
                      width: screenWidth,
                    ),
                  ),
              NestedScrollView(
                headerSliverBuilder: (context, innerBoxIsScrolled) => [
                  // CustomAppBar(
                  //   actions: actionsForCurrentTab(tabIndex),
                  // ),
                ],
                body: TabBarView(
                  physics: const NeverScrollableScrollPhysics(),
                  children: [
                    RefreshIndicator(
                      onRefresh: () async {
                        context.read<AuthBloc>().add(RefreshUser(context));
                        context
                            .read<NotificationBloc>()
                            .add(const FetchNotifications());
                      },
                      child: CustomScrollView(
                        slivers: [
                          SliverList(
                            delegate: SliverChildListDelegate(
                              [
                                Padding(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: universalPadding),
                                  child: ResponsiveSizer(
                                    builder:
                                        (context, orientation, screenType) {
                                      return const Mobile();
                                      // TODO: Adjust for mobile and tablet layouts
                                    },
                                  ),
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
            color: state.activeRole == UserRole.SERVICE_PROVIDER
                ? Colors.transparent
                : AppColors.primary,
            child: CustomTabBar(
              currentTabIndex: tabIndex,
              activeRole: state.activeRole,
            ),
          ),
        );
      }),
    );
  }
}
