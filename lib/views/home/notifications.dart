import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';
import 'package:provider/provider.dart';
import 'package:tipapp/models/notifications/notificationsResponse.dart';
import 'package:tipapp/services/access_token/access_token.dart';
import 'package:tipapp/viewModels/notifications/notificationViewModel.dart';
import 'package:tipapp/views/home/aboutUs/about_us.dart';
import 'package:tipapp/views/home/home.dart';
import 'package:tipapp/views/home/myProfile/my_profile_view.dart';
import 'package:tipapp/views/home/review/review.dart';
import 'package:tipapp/views/home/scan/tip_balance.dart';
import 'package:tipapp/widgets/dataNo/empty_data.dart';
import 'package:tipapp/widgets/errorBarSnack/notification_pop.dart';
import 'package:tipapp/widgets/log_with_text.dart';
import 'package:tipapp/widgets/notificationItemWidget.dart';

class Notifications extends StatefulWidget {
  const Notifications({Key? key}) : super(key: key);
  @override
  _NotificationsState createState() => _NotificationsState();
}

class _NotificationsState extends State<Notifications> {
  @override
  void initState() {
    super.initState();
    final viewModel =
        Provider.of<NotificationViewModel>(context, listen: false);
    viewModel.scrollController.addListener(viewModel.onScroll);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      viewModel.setIsAsync(true);
      viewModel.clearData();
      viewModel.markAllAsRead();
      _loadNotifications();
    });
  }

  void _loadNotifications() async {
    final viewModel =
        Provider.of<NotificationViewModel>(context, listen: false);
    viewModel.setPage(1);
    await viewModel.fetchNotifications();
  }

  @override
  void dispose() {
    final viewModel =
        Provider.of<NotificationViewModel>(context, listen: false);
    viewModel.scrollController.dispose();
    super.dispose();
  }

  void _handleNotificationTap(NotificationItem notification) async {
    final TokenStorage _tokenStorage = TokenStorage();

    // Await the result of getUserRole
    final userType = await _tokenStorage.getUserRole();
    print('UserType: $userType'); // Debugging statement

    final userRoleTagBoth = await _tokenStorage.getRoleTag();
    print('RoleTag: $userRoleTagBoth'); // Debugging statement

    if (notification.title == "New Tip Received") {
      if (userType == "sp") {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const TipBalancePage()),
        );
      } else if (userType == "tp") {
        ToastNotification.showErrorToast("You should be a service provider");
      } else if (userType == "both" && userRoleTagBoth == "tp") {
        ToastNotification.showErrorToast(
            "You should switch as a service provider to open this notification");
      } else if (userType == "both" && userRoleTagBoth == "sp") {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const TipBalancePage()),
        );
      }
    } else if (notification.title == "New Comment Added") {
      if (userType == "tp") {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const ReviewPage()),
        );
      } else if (userType == "sp") {
        ToastNotification.showErrorToast("You should be a tipper");
      } else if (userType == "both" && userRoleTagBoth == "sp") {
        ToastNotification.showErrorToast(
            "You should switch as a tipper to open this notification");
      } else if (userType == "both" && userRoleTagBoth == "tp") {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const ReviewPage()),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        forceMaterialTransparency: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
        // actions: [
        //   IconButton(
        //     icon: const Icon(Icons.notification_add_outlined,
        //         size: 30.0, color: Colors.black),
        //     onPressed: () => {},
        //   ),
        // ],
      ),
      body: SafeArea(
        child: Consumer<NotificationViewModel>(
          builder: (context, viewModel, child) {
            return LayoutBuilder(
              builder: (context, constraints) {
                return ModalProgressHUD(
                    progressIndicator: const CircularProgressIndicator(
                      valueColor: AlwaysStoppedAnimation<Color>(Colors
                          .black), // Set your desired color for the circular progress
                    ),
                    inAsyncCall: viewModel.isAsync,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Center(child: LogoWithText()),
                        const SizedBox(
                          height: 50,
                          child: Center(
                              child: Text(
                            'Notifications',
                            style: TextStyle(
                                fontSize: 22.0, fontWeight: FontWeight.bold),
                          )),
                        ),
                        Expanded(
                            child: RefreshIndicator(
                                onRefresh: viewModel.fetchNotificationRefresh,
                                child: viewModel.isAsync
                                    ? const SizedBox() // Hide "No data found" while loading
                                    : (viewModel.notifications?.isNotEmpty ??
                                            false)
                                        ? ListView.builder(
                                            physics:
                                                const AlwaysScrollableScrollPhysics(),
                                            itemCount: (viewModel.notifications
                                                        ?.length ??
                                                    0) +
                                                1, // +1 for loading indicator
                                            itemBuilder: (BuildContext context,
                                                int index) {
                                              if (index ==
                                                  viewModel
                                                      .notifications?.length) {
                                                return viewModel.isLoading &&
                                                        !viewModel.isRefreshing
                                                    ? const Center(
                                                        child:
                                                            CircularProgressIndicator())
                                                    : const SizedBox();
                                              } else {
                                                return NotificationWidget(
                                                  notification: viewModel
                                                      .notifications?[index],
                                                  onTap: _handleNotificationTap,
                                                );
                                              }
                                            },
                                            controller:
                                                viewModel.scrollController,
                                          )
                                        : const NoDataWidget()))
                      ],
                    ));
              },
            );
          },
        ),
      ),
    );
  }
}
