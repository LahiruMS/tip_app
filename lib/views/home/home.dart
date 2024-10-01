import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:provider/provider.dart';
import 'package:tipapp/services/access_token/access_token.dart';
import 'package:tipapp/viewModels/home/home_view_model.dart';
import 'package:tipapp/viewModels/login/login_view_model.dart';
import 'package:tipapp/viewModels/notifications/notificationViewModel.dart';
import 'package:tipapp/views/home/aboutUs/about_us.dart';
import 'package:tipapp/views/home/how-it-works/how_it_works-service-provider.dart';
import 'package:tipapp/views/home/how-it-works/how_it_works-tipper.dart';
import 'package:tipapp/views/home/myProfile/my_profile_view.dart';
import 'package:tipapp/views/home/notifications.dart';
import 'package:tipapp/views/home/notifications-temp-page.dart';
import 'package:tipapp/views/home/review/review.dart';
import 'package:tipapp/views/home/review/review_with_reply.dart';
import 'package:tipapp/views/home/scan/qa_home.dart';
import 'package:tipapp/views/home/scan/tip_balance.dart';
import 'package:tipapp/views/home/tipHistory/tip_histroy.dart';
import 'package:tipapp/views/login/login.dart';
import 'package:tipapp/views/signUp/sign_up.dart';
import 'package:tipapp/widgets/home/dialog_utils.dart';
import 'package:tipapp/widgets/home/item_main.dart';
import 'package:tipapp/widgets/log_with_text.dart';
import 'package:tipapp/widgets/logout-confirmation.dart';

class HomePage extends StatelessWidget {
  final String userType;
  final String loginBoth;

  const HomePage({
    super.key,
    required this.userType,
    required this.loginBoth,
  });

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => NotificationViewModel()),
      ],
      child: Consumer<HomeViewModel >(
        builder: (context, homeViewModel, child) {
          final TokenStorage tokenStorage = TokenStorage();
          tokenStorage.saveRoleTag(userType);
          final effectiveUserRole =
              userType == "both" ? homeViewModel.userRole : userType;

          // Fetch notifications when the page loads
          WidgetsBinding.instance.addPostFrameCallback((_) {
            Provider.of<NotificationViewModel>(context, listen: false)
                .fetchNotifications();
          });
          return Scaffold(
            resizeToAvoidBottomInset: false,
            appBar: _buildAppBar(context, effectiveUserRole),
            body: HomeBody(userRole: effectiveUserRole),
          );
        },
      ),
    );
  }

  AppBar _buildAppBar(BuildContext context, String? userRole) {
    final loginViewModel = Provider.of<LoginViewModel>(context, listen: false);

    return AppBar(
      toolbarHeight: 38,
      forceMaterialTransparency: true,
      automaticallyImplyLeading: false,
      actions: [
        IconButton(
          icon: const Icon(Icons.repeat_on_rounded,
              size: 30.0, color: Colors.black),
          onPressed: () => showRolePopup(context, userRole!, loginBoth),
        ),
        // IconButton(
        //   icon: const Icon(Icons.logout, size: 30.0, color: Colors.black),
        //   onPressed: () async {
        //     SignOutDialog.show(context);
        //   },
        // ),
      ],
    );
  }
}

class HomeBody extends StatelessWidget {
  final String? userRole;

  const HomeBody({super.key, required this.userRole});

  @override
  Widget build(BuildContext context) {
    final role = userRole ?? 'default';
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;
    double top;
    if (screenWidth > 600) {
      top = 0.28;
    } else if (screenWidth > 500 && screenWidth <= 540) {
      top = 0.25;
    } else {
      top = 0.24;
    }

    return SafeArea(
      child: Stack(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const LogoWithText(),
              // SizedBox(height: screenHeight * 0.1),
              QRCodeCard(role: role),
              Expanded(
                child: role == 'tp'
                    ? TPMainGrid(userRole: role)
                    : SMainGrid(userRole: role),
              ),
            ],
          ),
          // Positioned(
          //   top: screenHeight * top,
          //   child: QRCodeCard(role: role),
          // ),
        ],
      ),
    );
  }
}

class SMainGrid extends StatelessWidget {
  final String userRole;

  const SMainGrid({super.key, required this.userRole});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;
    final crossAxisCount = screenWidth > 500 ? 3 : 2;

    return Column(
      children: [
        // Add a SizedBox for spacing
        SizedBox(height: screenHeight * 0),
        Expanded(
          child: Container(
            color: Colors.black, // Ensure background is consistent
            padding: EdgeInsets.symmetric(
              horizontal: screenWidth * 0.17,
              vertical: screenHeight * 0.04,
            ),
            child: GridView.builder(
              physics:
                  const NeverScrollableScrollPhysics(), // Disable scrolling
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: crossAxisCount,
                crossAxisSpacing:
                    screenWidth * 0.1, // Decrease horizontal spacing
                mainAxisSpacing: screenWidth * 0.1, // Decrease vertical spacing
              ),
              itemCount:
                  6, // Adjusted the itemCount to reflect the actual number of items
              itemBuilder: (context, index) {
                return _buildGridItem(context, index, userRole);
              },
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildGridItem(BuildContext context, int index, String userRole) {
    final notificationViewModel = Provider.of<NotificationViewModel>(context);
    switch (index) {
      case 0:
        return const IconMainNavigationWidget(
          svgPath: 'lib/utils/svg/about-us.svg',
          label: 'About Us',
          page: AboutUsPage(),
        );
      case 1:
        return IconMainNavigationWidget(
          svgPath: 'lib/utils/svg/how-it-works.svg',
          label: 'How it Works',
          page: userRole == 'sp'
              ? const HowItWorksServiceProvider()
              : const HowItWorksTipper(),
        );
      case 2:
        return IconMainNavigationWidget(
          svgPath: 'lib/utils/svg/tip-balance.svg',
          label: 'Tip Balance',
          page: userRole == 'tp'
              ? const TipHistoryPage()
              : const TipBalancePage(),
        );
      case 3:
        return IconMainNavigationWidget(
          svgPath: 'lib/utils/svg/reviews.svg',
          label: 'Reviews',
          page: userRole == 'tp'
              ? const ReviewPage()
              : const ReviewWithReplyPage(),
        );
      case 4:
        return IconMainNavigationWidget(
          svgPath: 'lib/utils/svg/my-profile.svg',
          label: 'My Profile',
          page: MyProfileViewPage(userRole: userRole),
        );
      case 5:
        return IconMainNavigationWidget(
          svgPath: notificationViewModel.hasUnreadNotifications
              ? 'lib/utils/svg/notifications-unread.svg' // You'll need to create this asset
              : 'lib/utils/svg/notifications.svg',
          label: 'Notifications',
          page: const Notifications(),
          onTap: () async {
            // Call markAllAsRead when the button is clicked
            await notificationViewModel.onNotificationClick(index);
            // Navigate to notifications page after marking as read
            // Navigator.push(
            //   context,
            //   MaterialPageRoute(builder: (context) => const Notifications()),
            // );
          },

        );
      default:
        return Container();
    }
  }
}

class TPMainGrid extends StatelessWidget {
  final String userRole;

  const TPMainGrid({super.key, required this.userRole});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;
    final crossAxisCount = screenWidth > 500 ? 3 : 2;

    return Column(
      children: [
        // Add a SizedBox for spacing
        SizedBox(height: screenHeight * 0),
        Expanded(
          child: Container(
            color: Colors.black, // Ensure background is consistent
            padding: EdgeInsets.symmetric(
              horizontal: screenWidth * 0.17,
              vertical: screenHeight * 0.04,
            ),
            child: GridView.builder(
              physics:
                  const NeverScrollableScrollPhysics(), // Disable scrolling
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: crossAxisCount,
                crossAxisSpacing:
                    screenWidth * 0.1, // Decrease horizontal spacing
                mainAxisSpacing: screenWidth * 0.1, // Decrease vertical spacing
              ),
              itemCount:
                  6, // Adjusted the itemCount to reflect the actual number of items
              itemBuilder: (context, index) {
                return _buildGridItem(context, index, userRole);
              },
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildGridItem(BuildContext context, int index, String userRole) {
    final notificationViewModel = Provider.of<NotificationViewModel>(context);
    switch (index) {
      case 0:
        return const IconMainNavigationWidget(
          svgPath: 'lib/utils/svg/about-us.svg',
          label: 'About Us',
          page: AboutUsPage(),
        );
      case 1:
        return IconMainNavigationWidget(
          svgPath: 'lib/utils/svg/how-it-works.svg',
          label: 'How it Works',
          page: userRole == 'tp'
              ? const HowItWorksTipper()
              : const HowItWorksServiceProvider(),
        );
      case 2:
        return IconMainNavigationWidget(
          svgPath: 'lib/utils/svg/tip-balance.svg',
          label: 'Tip History',
          page: userRole == 'tp'
              ? const TipHistoryPage()
              : const TipBalancePage(),
        );
      case 3:
        return IconMainNavigationWidget(
          svgPath: 'lib/utils/svg/reviews.svg',
          label: 'Reviews',
          page: userRole == 'tp'
              ? const ReviewPage()
              : const ReviewWithReplyPage(),
        );
      case 4:
        return IconMainNavigationWidget(
          svgPath: 'lib/utils/svg/my-profile.svg',
          label: 'My Profile',
          page: MyProfileViewPage(
            userRole: userRole,
          ),
        );
      case 5:
        return IconMainNavigationWidget(
          svgPath: notificationViewModel.hasUnreadNotifications
              ? 'lib/utils/svg/notifications-unread.svg' // You'll need to create this asset
              : 'lib/utils/svg/notifications.svg',
          label: 'Notifications',
          page: const Notifications(),
          onTap: () async {
            // Call markAllAsRead when the button is clicked
            await notificationViewModel.onNotificationClick(index);
            // Navigate to notifications page after marking as read
            // Navigator.push(
            //   context,
            //   MaterialPageRoute(builder: (context) => const Notifications()),
            // );
          },
        );
      default:
        return Container();
    }
  }
}
