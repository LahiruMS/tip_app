import 'package:flutter/material.dart';
import 'package:provider/provider.dart'; // Import the Provider package
import 'package:tipapp/viewModels/tipHistory/tip_history_view_model.dart';
import 'package:tipapp/views/home/home.dart';
import 'package:tipapp/views/home/my-withdrawals/my-withdrawals.dart';
import 'package:tipapp/widgets/log_with_text.dart';

class SuccessWithdrawSpPage extends StatefulWidget {
  const SuccessWithdrawSpPage({super.key});

  @override
  _SuccessWithdrawPageState createState() => _SuccessWithdrawPageState();
}

class _SuccessWithdrawPageState extends State<SuccessWithdrawSpPage> {
  @override
  Widget build(BuildContext context) {
    final mediaQuery = MediaQuery.of(context);
    final screenWidth = mediaQuery.size.width;

    void onBackPress(tipViewModel) {
      String userRole = tipViewModel.userRole ?? '';

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => HomePage(
            userType: 'sp',
            loginBoth: userRole == "both" ? userRole : 'sp',
          ),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 28,
        forceMaterialTransparency: true,
        automaticallyImplyLeading: false,
      ),
      body: SafeArea(
        child: Consumer<TipViewModel>(
          builder: (context, tipViewModel, child) {
            return WillPopScope(
              onWillPop: () async {
                onBackPress(tipViewModel);
                return true;
              },
              child: SingleChildScrollView(
                child: Padding(
                  padding: EdgeInsets.all(
                      screenWidth * 0.058), // Adjust padding dynamically
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment
                        .center, // Ensure all items are centered
                    children: [
                      const Center(
                        child: LogoWithText(),
                      ),
                      Center(
                        child: Image.asset(
                          'lib/utils/home/correct.png', // Ensure this path is correct
                          width: screenWidth *
                              0.4, // Adjust the size to fit various screen widths
                        ),
                      ),
                      const SizedBox(height: 20.0),
                      const Center(
                        child: Text(
                          'Success!',
                          style: TextStyle(
                            fontSize: 24.0,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      const SizedBox(height: 10.0),
                      Padding(
                        padding: EdgeInsets.symmetric(
                            horizontal:
                                screenWidth * 0.05), // Adjust horizontal padding
                        child: Text(
                          'You have successfully withdrawn the amount',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 18.0,
                            fontWeight: FontWeight.w700,
                            color: Colors.grey[700],
                          ),
                        ),
                      ),
                      const SizedBox(height: 35.0),
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.white,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                            padding: const EdgeInsets.symmetric(vertical: 16),
                          ),
                          onPressed: () {
                            // Handle user role and navigation
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (context) => MyWithdrawals()),
                            );
                          },
                          child: const Text(
                            'My Withdrawals',
                            style: TextStyle(fontSize: 16, color: Colors.black),
                          ),
                        ),
                      ),
                      const SizedBox(height: 20.0),
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.black,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                            padding: const EdgeInsets.symmetric(vertical: 16),
                          ),
                          onPressed: () {
                            onBackPress(tipViewModel);
                          },
                          child: const Text(
                            'Back to Home',
                            style: TextStyle(fontSize: 16, color: Colors.white),
                          ),
                        ),
                      ),
                      const SizedBox(height: 20.0), // Adjust spacing as needed
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
