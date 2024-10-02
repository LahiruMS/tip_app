import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tipapp/viewModels/login/login_view_model.dart';
import 'package:tipapp/viewModels/register/register_view_model.dart';
import 'package:tipapp/views/home/home.dart';
import 'package:tipapp/views/signUp/upload_sign_up.dart';
import 'package:tipapp/widgets/log_with_text.dart';

class WelcomeBeginPage extends StatelessWidget {
  final String initiator;

  const WelcomeBeginPage({super.key, this.initiator = "login"});

  @override
  Widget build(BuildContext context) {
    constructChild(String loginBoth) {
      return Scaffold(
        appBar: AppBar(
          forceMaterialTransparency: true,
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
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Center(child: LogoWithText()),
                      SizedBox(height: screenHeight * 0.08),
                      _buildWelcomeText(screenHeight),
                      SizedBox(height: screenHeight * 0.08),
                      _buildRoleSelectionButtons(context, loginBoth, buttonWidth, screenHeight),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      );
    }
    if (initiator == "login") {
      return Consumer<LoginViewModel>(
        builder: (context, loginRole, child) {
          return constructChild(loginRole.authUser?.role ?? 'unknown');
        },
      );
    } else {
      return Consumer<RegisterViewModel>(
        builder: (context, loginRole, child) {
          return constructChild(loginRole.authUser?.role ?? 'unknown');
        },
      );
    }
  }

  Widget _buildWelcomeText(double screenHeight) {
    return Center(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: <Widget>[
          const Text(
            'Welcome',
            style: TextStyle(
              fontSize: 30.0,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: screenHeight * 0.015),
          const Center(
            child: Text(
              'Please tip for the service you have received, rate my service and leave your feedback.',
              textAlign: TextAlign.center, // This ensures text is aligned to the center
              style: TextStyle(
                fontSize: 15.0,
                fontWeight: FontWeight.w400,
              ),
            ),
          ),
          SizedBox(height: screenHeight * 0.015),
          const Center(
            child: const Text(
              'It has been a pleasure to serve you.',
              style: TextStyle(
                fontSize: 15.0,
                fontWeight: FontWeight.w400,
              ),
            ),
          ),
          SizedBox(height: screenHeight * 0.08),
          const Text(
            'I am the',
            style: TextStyle(
              fontSize: 24.0,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRoleSelectionButtons(BuildContext context, String loginBoth, double buttonWidth, double screenHeight) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Align(
          alignment: Alignment.bottomLeft,
          child: Text(
            'Please Select',
            style: TextStyle(
              fontSize: 15.0,
              fontWeight: FontWeight.w400,
            ),
          ),
        ),
        SizedBox(height: screenHeight * 0.02),
        _buildElevatedButton(
          context,
          'Service Provider',
          buttonWidth,
          () => _navigateToRolePage(context, loginBoth, 'sp'),
        ),
        SizedBox(height: screenHeight * 0.02),
        _buildOutlineButton(
          context,
          'Tipper',
          buttonWidth,
          () => _navigateToRolePage(context, loginBoth, 'tp'),
        ),
        SizedBox(height: screenHeight * 0.02),
      ],
    );
  }

  Widget _buildElevatedButton(BuildContext context, String label, double width, VoidCallback onPressed) {
    return Center(
      child: SizedBox(
        width: width,
        child: ElevatedButton(
          onPressed: onPressed,
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.black,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 16.0),
            child: Text(
              label,
              style: const TextStyle(fontSize: 16.0, color: Colors.white),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildOutlineButton(BuildContext context, String label, double width, VoidCallback onPressed) {
    return Center(
      child: SizedBox(
        width: width,
        child: ElevatedButton(
          onPressed: onPressed,
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.white,
            elevation: 0, // Disable the elevation
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
              side: const BorderSide(
                color: Colors.black, // Add black outline
                width: 1, // Width of the outline
              ),
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 16.0),
            child: Text(
              label,
              style: const TextStyle(fontSize: 16.0, color: Colors.black),
            ),
          ),
        ),
      ),
    );
  }

  void _navigateToRolePage(BuildContext context, String loginBoth, String userType) {
    print(111);
    print(loginBoth);
    final page = loginBoth == "both" ? HomePage(userType: userType, loginBoth: loginBoth) : SignUpImagePage(userType: userType);
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => page),
    );
  }
}
