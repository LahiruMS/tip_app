import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tipapp/viewModels/tipHistory/tip_history_view_model.dart';
import 'package:tipapp/widgets/log_with_text.dart';
import 'package:tipapp/widgets/review/review_tip_list_item.dart';

class TipHistoryPage extends StatefulWidget {
  const TipHistoryPage({super.key});

  @override
  _TipHistoryPageState createState() => _TipHistoryPageState();
}

class _TipHistoryPageState extends State<TipHistoryPage> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _loadTipsBasedOnRole();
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
        actions: [
          IconButton(
            icon: const Icon(Icons.notification_add_outlined,
                size: 30.0, color: Colors.black),
            onPressed: () => {},
          ),
        ],
      ),
      body: SafeArea(
        child: Consumer<TipViewModel>(
          builder: (context, viewModel, child) {
            return LayoutBuilder(
              builder: (context, constraints) {
                final screenHeight = constraints.maxHeight;
                final screenWidth = constraints.maxWidth;

                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Center(child: LogoWithText()),
                    SizedBox(height: screenHeight * 0.03),
                    _buildTotalTipsSection(screenHeight, viewModel),
                    SizedBox(height: screenHeight * 0.03),
                    _buildTipHistoryTitle(screenWidth),
                    SizedBox(height: screenHeight * 0.02),
                    Expanded(
                      child: Stack(
                        children: [
                          _buildTipsList(viewModel, screenHeight, screenWidth),
                        ],
                      ),
                    ),
                  ],
                );
              },
            );
          },
        ),
      ),
    );
  }

  /// This method builds the total tips section UI.
  Widget _buildTotalTipsSection(double screenHeight, TipViewModel viewModel) {
    return Center(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: <Widget>[
          Text(
            'AED ${viewModel.balanceResponse?.balance.toStringAsFixed(2) ?? '0.00'}',
            style: const TextStyle(fontSize: 28.0, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: screenHeight * 0.02),
          const Text(
            'Total Tips Sent',
            style: TextStyle(fontSize: 16.0, fontWeight: FontWeight.w400),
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
        style: TextStyle(fontSize: 22.0, fontWeight: FontWeight.bold),
      ),
    );
  }

  /// This method builds the tips list UI.
  Widget _buildTipsList(
      TipViewModel viewModel, double screenHeight, double screenWidth) {
    final totalItems =
        (viewModel.tips?.length ?? 0) + (viewModel.tipper?.length ?? 0);
    final cardHeight = (totalItems <= 4) ? screenHeight * 0.7 : null;

    return SingleChildScrollView(
      child: SafeArea(
        child: SizedBox(
          height: cardHeight,
          child: Card(
            color: Colors.white,
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(22)),
            margin: EdgeInsets.zero,
            child: Padding(
              padding: EdgeInsets.all(screenWidth * 0.05),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: _buildTipsListContent(viewModel, screenHeight),
              ),
            ),
          ),
        ),
      ),
    );
  }

  /// This method builds the content of the tips list, displaying service provider or tipper tips.
  List<Widget> _buildTipsListContent(
      TipViewModel viewModel, double screenHeight) {
    final tipsWidgets = <Widget>[];

    if (viewModel.userRole == "sp" || viewModel.userRoleTagBoth == "sp") {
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
        tipsWidgets.add(
          const Center(
            child: CircularProgressIndicator(
              color: Colors.black,
            ),
          ),
        );
      }
    }

    if (viewModel.userRole == "tp" || viewModel.userRoleTagBoth == "tp") {
      tipsWidgets.add(SizedBox(height: screenHeight * 0.02));
      if (viewModel.tipper != null) {
        if (viewModel.tipper!.isNotEmpty) {
          tipsWidgets.addAll(
            viewModel.tipper!.map(
              (tipper) => Padding(
                padding: EdgeInsets.only(bottom: screenHeight * 0.02),
                child: ReviewTipListItem(
                  name:
                      '${tipper.serviceProvider.firstName} ${tipper.serviceProvider.lastName}',
                  amount: tipper.amount,
                  date: tipper.createdAt,
                  photoUrl: tipper.serviceProvider.profilePictureUrl,
                ),
              ),
            ),
          );
        } else {
          // Handle the case where the list is empty
          tipsWidgets.add(
            const Center(
              child: Text(
                'No data available',
                style: TextStyle(fontSize: 12),
              ),
            ),
          );
        }
      } else {
        // Show a loading indicator when tips are null (data is being loaded)
        tipsWidgets.add(
          const Center(
            child: CircularProgressIndicator(
              color: Colors.black,
            ),
          ),
        );
      }
    }

    return tipsWidgets;
  }
}
