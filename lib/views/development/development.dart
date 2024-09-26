import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tipapp/viewModels/login/forgot_password_view_model.dart';
import 'package:tipapp/views/login/login.dart';
import 'package:tipapp/widgets/log_with_text.dart';

class UnderDevelopmentPage extends StatefulWidget {
  const UnderDevelopmentPage({super.key});

  @override
  _UnderDevelopmentPageState createState() => _UnderDevelopmentPageState();
}

class _UnderDevelopmentPageState extends State<UnderDevelopmentPage> {
  final TextEditingController _emailController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Consumer<ForgotPasswordViewModel>(
      builder: (context, forgotPasswordViewModel, child) {
        return Scaffold(
          resizeToAvoidBottomInset: false,
          appBar: AppBar(
            forceMaterialTransparency: true,
            toolbarHeight: 28,
            leading: IconButton(
              icon: const Icon(Icons.arrow_back), // Back button icon
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const LoginPage()),
                );
              },
            ),
          ),
          body: LayoutBuilder(
            builder: (context, constraints) {
              final screenHeight = constraints.maxHeight;
              final screenWidth = constraints.maxWidth;

              return SingleChildScrollView(
                padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.05),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: <Widget>[
                    const Center(
                      child: LogoWithText(),
                    ),
                    SizedBox(height: screenHeight * 0.03),
                    // Add icon in the middle
                    const Icon(
                      Icons.construction, // Icon representing development
                      size: 50.0,
                      color: Color.fromARGB(
                          255, 0, 0, 0), // Change color if needed
                    ),
                    SizedBox(height: screenHeight * 0.02),
                    const Text(
                      'Under Development',
                      style: TextStyle(
                        fontSize: 20.0,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: screenHeight * 0.02),
                    const Text(
                      'This feature is currently under development. Please check back later.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 14.0,
                        color: Color(0xFF6F6F6F),
                      ),
                    ),
                    SizedBox(height: screenHeight * 0.03),
                  ],
                ),
              );
            },
          ),
        );
      },
    );
  }

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }
}
