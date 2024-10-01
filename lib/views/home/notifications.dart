import 'package:flutter/material.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';
import 'package:provider/provider.dart';
import 'package:tipapp/viewModels/notifications/notificationViewModel.dart';
import 'package:tipapp/widgets/dataNo/empty_data.dart';
import 'package:tipapp/widgets/log_with_text.dart';
import 'package:tipapp/widgets/notificationItemWidget.dart';

class Notifications extends StatefulWidget {
  const Notifications({super.key});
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
                                                return InkWell(
                                                  onTap: () {},
                                                  child: NotificationWidget(
                                                      notification: viewModel
                                                              .notifications?[
                                                          index]),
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
