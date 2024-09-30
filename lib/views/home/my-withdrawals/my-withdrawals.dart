import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:tipapp/viewModels/tipHistory/tip_history_view_model.dart';
import 'package:tipapp/views/home/home.dart';
import 'package:tipapp/widgets/log_with_text.dart';

class MyWithdrawals extends StatelessWidget {
  const MyWithdrawals({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        forceMaterialTransparency: true,
        toolbarHeight: 56,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_outlined),
            onPressed: () {},
          ),
        ],
      ),
      body: SafeArea(
        child: Consumer<TipViewModel>(
          builder: (context, tipViewModel, child) {
            return LayoutBuilder(
              builder: (context, constraints) {
                final screenHeight = constraints.maxHeight;
                final screenWidth = constraints.maxWidth;
                final buttonWidth = screenWidth * 0.96;

                return Column(
                  children: [
                    const Center(child: LogoWithText()),
                    const SizedBox(height: 30),
                    const Text(
                      'My Withdrawal',
                      style: TextStyle(
                        color: Colors.black,
                        fontFamily: 'Poppins',
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    SizedBox(height: screenHeight * 0.03),
                    _buildTotalTipsSection(screenHeight, tipViewModel),
                    SizedBox(height: screenHeight * 0.03),
                    Expanded(
                      child: Center(
                        child: _buildTipWithdrawalHistory(
                            screenWidth, buttonWidth, context, tipViewModel),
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

  Widget _buildTotalTipsSection(double screenHeight, TipViewModel viewModel) {
    final formattedBalance = viewModel.balanceResponse?.balance != null
        ? NumberFormat.currency(locale: 'en_AE', symbol: '', decimalDigits: 2)
            .format(viewModel.balanceResponse?.balance)
        : '0.00';
    return Center(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: <Widget>[
          const Text(
            'Total Tip Withdrawal Amount',
            style: TextStyle(fontSize: 14.0, fontWeight: FontWeight.w400),
          ),
          SizedBox(height: screenHeight * 0.01),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 24.0, vertical: 21.0),
            child: Text(
              "The currently withdrawn amount is not visible. Please check back later.",
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Colors.grey[400],
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          SizedBox(height: screenHeight * 0.01),
          const Text(
            'AED',
            style: TextStyle(fontSize: 14.0, fontWeight: FontWeight.w400),
          ),
          SizedBox(height: screenHeight * 0.02),
        ],
      ),
    );
  }

  Widget _buildTipWithdrawalHistory(
      screenWidth, buttonWidth, context, tipViewModel) {
    // Dummy data for the withdrawal history
    final List<Map<String, dynamic>> withdrawalHistory = [
      {'date': '10 March 2021', 'amount': 10.00},
      {'date': '5 March 2021', 'amount': 20.00},
      {'date': '5 March 2021', 'amount': 20.00},
      {'date': '5 March 2021', 'amount': 20.00},
      {'date': '5 March 2021', 'amount': 20.00},
      {'date': '5 March 2021', 'amount': 20.00},
      {'date': '5 March 2021', 'amount': 20.00},
    ];

    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(10.0),
          topRight: Radius.circular(10.0),
        ),
      ),
      child: Column(
        children: [
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 24.0, vertical: 21.0),
            child: Center(
              child: Text(
                'Tip Withdrawal History',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
          const SizedBox(height: 20),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24.0),
            child: Text(
              'Currently this feature is under development. Please check back later.',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Colors.grey[400],
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          const Spacer(), // Pushes the button to the bottom
          Padding(
            padding: EdgeInsets.only(
                left: screenWidth * 0.05,
                right: screenWidth * 0.05,
                bottom: 20.0),
            child: SizedBox(
              width: buttonWidth,
              child: ElevatedButton(
                onPressed: () {
                  // Handle user role and navigation
                  String userRole = tipViewModel.userRole ?? '';

                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => HomePage(
                        userType: 'sp',
                        loginBoth: userRole == "both" ? userRole : 'sp',
                      ),
                    ),
                  );
                },
                style: ElevatedButton.styleFrom(
                  textStyle: const TextStyle(fontSize: 16.0),
                  foregroundColor: Colors.white,
                  backgroundColor: Colors.black,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: const Text('Back To Home'),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
