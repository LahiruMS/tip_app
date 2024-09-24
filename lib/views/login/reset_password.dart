import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tipapp/viewModels/login/forgot_password_view_model.dart';
import 'package:tipapp/views/login/verification_code.dart';
import 'package:tipapp/widgets/errorBarSnack/notification_pop.dart';
import 'package:tipapp/widgets/log_with_text.dart';

class ResetPasswordPage extends StatefulWidget {
  const ResetPasswordPage({super.key});

  @override
  _ResetPasswordPageState createState() => _ResetPasswordPageState();
}

class _ResetPasswordPageState extends State<ResetPasswordPage> {
  final TextEditingController _emailController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Consumer<ForgotPasswordViewModel>(
      builder: (context, forgotPasswordViewModel, child) {
        return Scaffold(
          resizeToAvoidBottomInset: false,
          appBar: AppBar(
            forceMaterialTransparency: true,
            toolbarHeight: 28, //
          ),
          body: LayoutBuilder(
            builder: (context, constraints) {
              final screenHeight = constraints.maxHeight;
              final screenWidth = constraints.maxWidth;
              final buttonWidth = screenWidth * 0.96;

              return SingleChildScrollView(
                padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.05),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: <Widget>[
                    const Center(
                      child: LogoWithText(),
                    ),
                    SizedBox(height: screenHeight * 0.03),
                    const Text(
                      'Forgot Password',
                      style: TextStyle(
                        fontSize: 20.0,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: screenHeight * 0.02),
                    RichText(
                      textAlign: TextAlign.center,
                      text: const TextSpan(
                        children: [
                          TextSpan(
                            text:
                                'Please enter your email address to receive\n',
                            style: TextStyle(
                              fontSize: 14.0,
                              color: Color(0xFF6F6F6F),
                              fontWeight: FontWeight.w500,
                              fontFamily: 'Poppins',
                            ),
                          ),
                          TextSpan(
                            text: 'an OTP code',
                            style: TextStyle(
                              fontSize: 14.0,
                              color: Color(0xFF6F6F6F),
                              fontWeight: FontWeight.w500,
                              fontFamily: 'Poppins',
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: screenHeight * 0.03),
                    TextFormField(
                      cursorColor: const Color.fromARGB(
                          255, 0, 0, 0), // Set the cursor color to black
                      style: const TextStyle(
                        color: Color.fromARGB(
                            255, 0, 0, 0), // Set the text color to black
                      ),
                      controller: _emailController,
                      decoration: InputDecoration(
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10.0),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderSide: const BorderSide(
                            color: Color.fromARGB(255, 207, 197,
                                197), // Set the enabled border color
                          ),
                          borderRadius: BorderRadius.circular(10.0),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderSide: const BorderSide(
                            color: Color.fromARGB(
                                255, 0, 0, 0), // Set the focused border color
                          ),
                          borderRadius: BorderRadius.circular(10.0),
                        ),
                        contentPadding: const EdgeInsets.symmetric(
                            vertical: 10.0,
                            horizontal: 12.0), // Add horizontal padding
                        labelText: 'Enter your email address',
                        labelStyle: const TextStyle(
                          color: Color.fromARGB(
                              255, 207, 197, 197), // Set the label text color
                        ),
                        floatingLabelBehavior: FloatingLabelBehavior.never,
                      ),
                    ),
                    SizedBox(height: screenHeight * 0.03),
                    Center(
                      child: SizedBox(
                        width: buttonWidth,
                        child: ElevatedButton(
                          onPressed: () async {
                            // Navigate to VerificationCodePage
                            try {
                              final email = _emailController.text;
                              await forgotPasswordViewModel
                                  .sendForgotPassword(email);

                              // Check if the widget is still mounted before using context
                              if (!mounted) return;

                              if (forgotPasswordViewModel.message != null) {
                                final success = forgotPasswordViewModel.message;
                                // Navigate to the home screen on successful sign-in
                                Navigator.pushReplacement(
                                  context,
                                  MaterialPageRoute(
                                      builder: (context) =>
                                          const VerificationCodePage()),
                                );
                                // Display an error message if sign-in fails
                                ToastNotification.showSuccessToast(
                                    context, success!);
                              } else {
                                // Display an error message if sign-in fails
                                ToastNotification.showErrorToast(
                                    context, "Email send failed");
                              }
                            } catch (e) {
                              if (kDebugMode) {
                                print(e);
                              }
                            }
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color.fromARGB(
                                255, 0, 0, 0), // Button color
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          child: const Padding(
                            padding: EdgeInsets.symmetric(vertical: 16.0),
                            child: Text(
                              'Next',
                              style: TextStyle(
                                fontSize: 16.0,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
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
