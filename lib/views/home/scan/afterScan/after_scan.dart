import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tipapp/viewModels/qr/qr_view_model.dart';
import 'package:tipapp/views/home/scan/tip_review.dart';
import 'package:tipapp/widgets/errorBarSnack/notification_pop.dart';
import 'package:tipapp/widgets/log_with_text.dart';
import 'package:tipapp/widgets/qr/age_view.dart';
import 'package:tipapp/widgets/qr/see_more.dart';

class ScanAfterPage extends StatefulWidget {
  final String qrData;

  const ScanAfterPage({super.key, required this.qrData});

  @override
  _ScanAfterPageState createState() => _ScanAfterPageState();
}

class _ScanAfterPageState extends State<ScanAfterPage> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      // Load QR Code data and user details after the initial build is complete
      final qrServiceViewModel =
          Provider.of<QRServiceViewModel>(context, listen: false);
      qrServiceViewModel.qrData = widget.qrData;
      qrServiceViewModel.loadUserDetails();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        forceMaterialTransparency: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
      ),
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final screenHeight = constraints.maxHeight;
            final screenWidth = constraints.maxWidth;
            final buttonWidth = screenWidth * 0.96;

            return SingleChildScrollView(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.05),
                child: Consumer<QRServiceViewModel>(
                  builder: (context, viewModel, child) {
                    if (viewModel.isLoading) {
                      return const Center(
                          child: CircularProgressIndicator(
                        color: Colors.black,
                      ));
                    } else if (viewModel.errorMessage != null) {
                      return const Center(child: Text(""));
                    } else if (viewModel.user == null) {
                      return const Center(
                          child: Text("No user data available"));
                    } else {
                      final user = viewModel.user;
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Center(child: LogoWithText()),
                          SizedBox(height: screenHeight * 0.04),
                          // Profile Section
                          Center(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Container(
                                  width: 150,
                                  height: 150,
                                  decoration: user!.profilePictureURL != null &&
                                          user.profilePictureURL.isNotEmpty
                                      ? BoxDecoration(
                                          image: DecorationImage(
                                            image: NetworkImage(
                                                user.profilePictureURL),
                                            fit: BoxFit.cover,
                                          ),
                                          borderRadius: const BorderRadius.all(
                                              Radius.circular(
                                                  75)), // Circular image
                                        )
                                      : null, // No decoration if profilePictureURL is null or empty
                                  child: user!.profilePictureURL != null &&
                                          user.profilePictureURL.isNotEmpty
                                      ? null // If there's a profile picture, don't show the text
                                      : Image.asset(
                                          'lib/utils/home/myprofile.png'), // Default text if no profile picture
                                ),
                                SizedBox(height: screenHeight * 0.01),
                                Text(
                                  user!.firstName + ' ' + user.lastName,
                                  style: const TextStyle(
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                SizedBox(height: screenHeight * 0.04),
                                Padding(
                                  padding: EdgeInsets.symmetric(
                                      horizontal: screenWidth * 0.01),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    children: [
                                      Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          const Text(
                                            'Age',
                                            style: TextStyle(
                                              fontSize: 15,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                          SizedBox(height: screenHeight * 0.01),
                                          UserInfo(
                                              dateOfBirth: user.dateOfBirth),
                                        ],
                                      ),
                                      SizedBox(width: screenWidth * 0.2),
                                      Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          const Text(
                                            'Tip App ID',
                                            style: TextStyle(
                                              fontSize: 15,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                          SizedBox(height: screenHeight * 0.01),
                                          Text(user.id.toString()),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                                SizedBox(height: screenHeight * 0.04),
                                Align(
                                  alignment: Alignment.centerLeft,
                                  child: Padding(
                                    padding: EdgeInsets.symmetric(
                                        horizontal: screenWidth * 0.01),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        const Text(
                                          'About Me',
                                          style: TextStyle(
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                        SizedBox(height: screenHeight * 0.01),
                                        BioSection(bio: user.bio),
                                      ],
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          // End Profile Section
                          SizedBox(height: screenHeight * 0.04),
                          SizedBox(
                            width: buttonWidth,
                            child: ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.black,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                padding:
                                    const EdgeInsets.symmetric(vertical: 16),
                              ),
                              onPressed: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => TipBalanceReviewPage(
                                      profileUrl: user.profilePictureURL ??
                                          '', // Pass empty if no URL
                                    ),
                                  ),
                                );
                                if (kDebugMode) {
                                  print('Back to Home');
                                }
                              },
                              child: const Text(
                                'Tip & Service Review',
                                style: TextStyle(
                                    fontSize: 20, color: Colors.white),
                              ),
                            ),
                          ),
                        ],
                      );
                    }
                  },
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
