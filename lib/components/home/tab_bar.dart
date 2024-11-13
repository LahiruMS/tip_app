import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:tipapp/components/common/core/circle_tab_indicator.dart';
import 'package:tipapp/components/common/core/core.dart';
import 'package:tipapp/config/themes/themes.dart';
import 'package:tipapp/state/auth/auth_bloc.dart';
import 'package:tipapp/state/notification/notification_bloc.dart';

class CustomTabBar extends StatelessWidget {
  final int currentTabIndex;
  final List<int> disabled = const [];

  const CustomTabBar({super.key, required this.currentTabIndex});

  Color getTabColor(int index) {
    if (disabled.contains(index)) {
      return AppColors.grayMedium;
    }
    return currentTabIndex == index ? Colors.white : AppColors.grayMedium;
  }

  @override
  Widget build(BuildContext context) {
    return TabBar(
      unselectedLabelColor: AppColors.grayMedium,
      labelColor: Colors.white,
      labelPadding: const EdgeInsets.all(0),
      indicatorPadding: const EdgeInsets.all(0),
      indicatorSize: TabBarIndicatorSize.tab,
      indicator: CircleTabIndicator(color: Colors.white, radius: 3),
      onTap: (index) {
        if (index == 4) {
          showQuestionDialog(
            context,
            question: AppLocalizations.of(context)!.doYouReallyWantToSignOut,
            onYes: (context) {
              context.read<AuthBloc>().add(Logout(context));
              Navigator.of(context).pop();
            },
            onNo: (context) => Navigator.of(context).pop(),
          );
          DefaultTabController.of(context).animateTo(DefaultTabController.of(context).previousIndex);
        } else {
          DefaultTabController.of(context).animateTo(index);
        }
      },
      tabs: [
        Tab(
          icon: SvgPicture.asset(
            "assets/images/svg/home.svg",
            width: 28,
            height: 28,
            colorFilter: ColorFilter.mode(getTabColor(0), BlendMode.srcIn),
          ),
        ),
        BlocBuilder<NotificationBloc, NotificationState>(
          buildWhen: (previous, current) => previous.forceReload != current.forceReload,
          builder: (context, state) {
            return Tab(
              icon: Stack(
                children: [
                  SvgPicture.asset(
                    "assets/images/svg/notifications.svg",
                    width: 28,
                    height: 28,
                    colorFilter: ColorFilter.mode(getTabColor(1), BlendMode.srcIn),
                  ),
                  if (state.hasUnreadNotifications())
                    Positioned(
                      right: 0,
                      top: 0,
                      child: Container(
                        padding: const EdgeInsets.all(2),
                        width: 6,
                        height: 6,
                        decoration: const BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                        ),
                      ),
                    ),
                ],
              ),
            );
          },
        ),
        Tab(
          icon: SvgPicture.asset(
            "assets/images/svg/help.svg",
            width: 30,
            height: 30,
            colorFilter: ColorFilter.mode(getTabColor(2), BlendMode.srcIn),
          ),
        ),
        Tab(
          icon: Transform.translate(
            offset: const Offset(0, -2),
            child: SvgPicture.asset(
              "assets/images/svg/person.svg",
              width: 28,
              height: 28,
              colorFilter: ColorFilter.mode(getTabColor(3), BlendMode.srcIn),
            ),
          ),
        ),
        Tab(
          icon: Transform.translate(
            offset: const Offset(0, -3),
            child: SvgPicture.asset(
              "assets/images/svg/logout.svg",
              width: 28,
              height: 28,
              colorFilter: ColorFilter.mode(getTabColor(4), BlendMode.srcIn),
            ),
          ),
        ),
      ],
    );
  }
}
