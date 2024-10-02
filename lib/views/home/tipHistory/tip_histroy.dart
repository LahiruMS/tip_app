import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tipapp/viewModels/myProfile/view_profile_view_model.dart';
import 'package:tipapp/viewModels/tipHistory/tip_history_view_model.dart';
import 'package:tipapp/widgets/dataNo/empty_data.dart';
import 'package:tipapp/widgets/log_with_text.dart';
import 'package:tipapp/widgets/responsive_list.dart';
import 'package:tipapp/widgets/review/review_tip_list_item.dart';
import 'package:tipapp/widgets/size_provider.dart';

class TipHistoryPage extends StatefulWidget {
  const TipHistoryPage({super.key});

  @override
  _TipHistoryPageState createState() => _TipHistoryPageState();
}

class _TipHistoryPageState extends State<TipHistoryPage> {
  double topSectionHeight = 0;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _loadTipsBasedOnRole();
      final profileViewModel = Provider.of<ProfileViewModel>(context, listen: false);
      profileViewModel.fetchUserDetails();
    });
  }

  /// This method loads tips based on the user role.
  void _loadTipsBasedOnRole() async {
    final viewModel = Provider.of<TipViewModel>(context, listen: false);
    await viewModel.loadTipsBasedOnRole();
    await viewModel.fetchBalance(); // Ensure balance is also fetched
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
        child: Consumer2<TipViewModel, ProfileViewModel>(
          builder: (context, tipViewModel, profileViewModel, child) {
            return LayoutBuilder(
              builder: (context, constraints) {
                final screenHeight = constraints.maxHeight;
                final screenWidth = constraints.maxWidth;
                return SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizeProvider(
                        onChildSize: (Size size) {
                          setState(() {
                            topSectionHeight = size.height;
                          });
                        },
                        child: Column(
                          children: [
                            const Center(child: LogoWithText()),
                            SizedBox(height: screenHeight * 0.03),
                            _buildTotalTipsSection(screenHeight, profileViewModel),
                            SizedBox(height: screenHeight * 0.03),
                            _buildTipHistoryTitle(screenWidth),
                            SizedBox(height: screenHeight * 0.02),
                          ],
                        ),
                      ),
                      ConstrainedBox(
                        constraints: BoxConstraints(minHeight: screenHeight - topSectionHeight),
                        child: _buildTipsList(tipViewModel, screenHeight, screenWidth),
                      ),
                    ],
                  ),
                );
              },
            );
          },
        ),
      ),
    );
  }

  /// This method builds the total tips section UI.
  Widget _buildTotalTipsSection(double screenHeight, ProfileViewModel viewModel) {
    return Center(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: <Widget>[
          Text(
            'AED ${viewModel.user?.totalTipsGiven ?? '0.00'}',
            style: const TextStyle(fontSize: 28.0, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: screenHeight * 0.02),
          const Text(
            'Total Tips Sent',
            style: TextStyle(
              fontSize: 16.0, // Font size
              fontStyle: FontStyle.normal, // Font style
              fontWeight: FontWeight.w800, // Font weight
              color: Color(0x80000000), // Black color with 50% opacity
            ),
            textAlign: TextAlign.center, // Center text alignment
          ),
          SizedBox(height: screenHeight * 0.03),
        ],
      ),
    );
  }

  /// This method builds the Tip History title UI.
  Widget _buildTipHistoryTitle(double screenWidth) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.05),
      child: const Text(
        'Tip History',
        style: TextStyle(
          fontSize: 16.0, // Font size
          fontStyle: FontStyle.normal, // Font style
          fontWeight: FontWeight.w800, // Font weight
          color: Colors.black, // Black color with 50% opacity
        ),
      ),
    );
  }

  /// This method builds the tips list UI.
  Widget _buildTipsList(TipViewModel viewModel, double screenHeight, double screenWidth) {
    return Card(
      color: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(22)),
      margin: EdgeInsets.zero,
      child: Padding(
        padding: EdgeInsets.all(screenWidth * 0.05),
        child: Column(
          children: _buildTipsListContent(viewModel, screenHeight),
        ),
      ),
    );
  }

  /// This method builds the content of the tips list, displaying service provider or tipper tips.
  List<Widget> _buildTipsListContent(TipViewModel viewModel, double screenHeight) {
    final tipsWidgets = <Widget>[];

    if (viewModel.userRole == null || viewModel.userRoleTagBoth == null) {
      return [
        const Center(
            child: CircularProgressIndicator(
          valueColor: AlwaysStoppedAnimation<Color>(Colors.black),
        ))
      ]; // Handle loading or null role
    }

    if ((viewModel.userRole == "sp" || viewModel.userRole == "both") && viewModel.userRoleTagBoth == "sp") {
      tipsWidgets.add(SizedBox(height: screenHeight * 0.02));

      if (viewModel.tips != null && viewModel.tips!.isNotEmpty) {
        tipsWidgets.addAll(
          viewModel.tips!.map(
            (tip) => Padding(
              padding: EdgeInsets.only(bottom: screenHeight * 0.02),
              child: ReviewTipListItem(
                name: '${tip.tipper.firstName} ${tip.tipper.lastName}',
                amount: tip.amount,
                date: tip.createdAt,
                photoUrl: tip.tipper.profilePictureURL,
              ),
            ),
          ),
        );
      } else {
        tipsWidgets.add(const NoDataWidget());
      }
    }

    if ((viewModel.userRole == "tp" || viewModel.userRole == "both") && viewModel.userRoleTagBoth == "tp") {
      tipsWidgets.add(SizedBox(height: screenHeight * 0.02));

      if (viewModel.tipper != null) {
        if (viewModel.tipper!.isNotEmpty) {
          tipsWidgets.addAll(
            viewModel.tipper!.map(
              (tipper) => Padding(
                padding: EdgeInsets.only(bottom: screenHeight * 0.02),
                child: ReviewTipListItem(
                  name: '${tipper.serviceProvider.firstName} ${tipper.serviceProvider.lastName}',
                  amount: tipper.amount,
                  date: tipper.createdAt,
                  photoUrl: tipper.serviceProvider.profilePictureUrl,
                ),
              ),
            ),
          );
        } else {
          tipsWidgets.add(const NoDataWidget());
        }
      } else {
        tipsWidgets.add(const Center(
            child: CircularProgressIndicator(
          valueColor: AlwaysStoppedAnimation<Color>(Colors.black),
        )));
      }
    }

    return tipsWidgets;
  }
}
