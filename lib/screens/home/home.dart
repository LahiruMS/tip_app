import 'package:flutter/material.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:tipapp/components/common/core/core.dart';
import 'package:tipapp/components/home/role_switch_sheet/role_switch_sheet.dart';
import 'package:tipapp/constants/constants.dart';

import 'mobile/mobile.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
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
    );
  }
}
