import 'package:flutter/material.dart';
import 'package:provider/provider.dart'; // Import the Provider package
import 'package:tipapp/viewModels/tipHistory/tip_history_view_model.dart';
import 'package:tipapp/views/home/home.dart';
import 'package:tipapp/widgets/log_with_text.dart';

class SuccessTipSpPage extends StatefulWidget {
  const SuccessTipSpPage({super.key});

  @override
  _SuccessTipPageState createState() => _SuccessTipPageState();
}

class _SuccessTipPageState extends State<SuccessTipSpPage> {
  @override
  Widget build(BuildContext context) {
    final mediaQuery = MediaQuery.of(context);
    final screenWidth = mediaQuery.size.width;

    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 28,
        forceMaterialTransparency: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
      ),
      body: SafeArea(
        child: Consumer<TipViewModel>(
          builder: (context, tipViewModel, child) {
            return SingleChildScrollView(
              child: Padding(
                padding: EdgeInsets.all(
                    screenWidth * 0.058), // Adjust padding as needed
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Center(
                      child: LogoWithText(),
                    ),
                    Center(
                      child: Image.asset(
                        'lib/utils/home/correct.png', // Ensure this path is correct
                        width: screenWidth * 0.5, // Adjust the size as needed
                      ),
                    ),
                    const SizedBox(height: 20.0),
                    const Center(
                      child: Text(
                        'Thank You!',
                        style: TextStyle(
                          fontSize: 24.0,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    const SizedBox(height: 10.0),
                    const Center(
                      child: Text(
                        'Thank you for using the tipping app!',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 18.0,
                          fontWeight: FontWeight.w200,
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
                        child: const Text(
                          'Back to Home',
                          style: TextStyle(fontSize: 20, color: Colors.white),
                        ),
                      ),
                    ),
                    const SizedBox(height: 20.0), // Adjust spacing as needed
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
