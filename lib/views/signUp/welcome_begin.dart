import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tipapp/viewModels/login/login_view_model.dart';
import 'package:tipapp/views/home/home.dart';
import 'package:tipapp/views/signUp/upload_sign_up.dart';
import 'package:tipapp/widgets/log_with_text.dart';
import 'package:tipapp/widgets/switchAccount/dialog_button.dart';

class WelcomeBeginPage extends StatelessWidget {
  const WelcomeBeginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<LoginViewModel>(
      builder: (context, loginRole, child) {
        final authUser = loginRole.authUser;
        final loginBoth =
            authUser?.role ?? 'unknown'; // Default value if authUser is null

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
                    padding:
                        EdgeInsets.symmetric(horizontal: screenWidth * 0.05),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Center(child: LogoWithText()),
                        SizedBox(height: screenHeight * 0.08),
                        _buildWelcomeText(screenHeight),
                        SizedBox(height: screenHeight * 0.1),
                        _buildRoleSelectionButtons(
                            context, loginBoth, buttonWidth),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        );
      },
    );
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
          const Text(
            'Please tip for the service you have received,',
            style: TextStyle(
              fontSize: 15.0,
              fontWeight: FontWeight.w400,
            ),
          ),
          const Text(
            'rate my service and leave your feedback.',
            style: TextStyle(
              fontSize: 15.0,
              fontWeight: FontWeight.w400,
            ),
          ),
          SizedBox(height: screenHeight * 0.015),
          const Text(
            'It has been a pleasure to serve you.',
            style: TextStyle(
              fontSize: 15.0,
              fontWeight: FontWeight.w400,
            ),
          ),
          SizedBox(height: screenHeight * 0.1),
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

  Widget _buildRoleSelectionButtons(
      BuildContext context, String loginBoth, double buttonWidth) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Align(
          alignment: Alignment.bottomLeft,
          child: Padding(
            padding: EdgeInsets.only(left: 16.0),
            child: Text(
              'Please Select',
              style: TextStyle(
                fontSize: 15.0,
                fontWeight: FontWeight.w400,
              ),
            ),
          ),
        ),
        const SizedBox(height: 16.0),
        _buildElevatedButton(
          context,
          'Service Provider',
          buttonWidth,
          () => _navigateToRolePage(context, loginBoth, 'sp'),
        ),
        const SizedBox(height: 8.0),
        _buildOutlineButton(
          context,
          'Tipper',
          buttonWidth,
          () => _navigateToRolePage(context, loginBoth, 'tp'),
        ),
      ],
    );
  }

  Widget _buildElevatedButton(BuildContext context, String label, double width,
      VoidCallback onPressed) {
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

  Widget _buildOutlineButton(BuildContext context, String label, double width,
      VoidCallback onPressed) {
    return Center(
      child: SizedBox(
        width: width,
        child: DialogButton(
          context: context,
          label: label,
          backgroundColor: Colors.white,
          textColor: Colors.black,
          onPressed: onPressed,
          isOutline: true,
        ),
      ),
    );
  }

  void _navigateToRolePage(
      BuildContext context, String loginBoth, String userType) {
    final page = loginBoth == "both"
        ? HomePage(userType: userType, loginBoth: loginBoth)
        : SignUpImagePage(userType: userType);
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => page),
    );
  }
}
