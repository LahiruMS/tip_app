import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:tipapp/components/common/core/circle_tab_indicator.dart';
import 'package:tipapp/components/common/core/core.dart';
import 'package:tipapp/config/themes/themes.dart';
import 'package:tipapp/state/auth/auth_bloc.dart';
import 'package:tipapp/state/notification/notification_bloc.dart';

class CustomTabBar extends StatelessWidget {
  final double? tabRotateAngle;
  final EdgeInsetsGeometry? tabPadding;
  final List<int> disabled = const [];

  const CustomTabBar({super.key, this.tabRotateAngle, this.tabPadding});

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
        const Tab(
          icon: Icon(
            Icons.home_rounded,
            size: 30,
          ),
        ),
        BlocBuilder<NotificationBloc, NotificationState>(
          buildWhen: (previous, current) => previous.forceReload != current.forceReload,
          builder: (context, state) {
            return Tab(
              icon: Stack(
                children: [
                  const Icon(
                    Icons.notifications,
                    size: 30,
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
        const Tab(
          icon: Icon(
            Icons.help,
            size: 30,
          ),
        ),
        const Tab(
          icon: Icon(
            Icons.person,
            size: 30,
          ),
        ),
        const Tab(
          icon: Icon(
            Icons.logout,
            size: 30,
          ),
        ),
      ],
    );
  }
}
