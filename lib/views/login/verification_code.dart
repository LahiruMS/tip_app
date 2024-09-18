import 'dart:developer' as developer;
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tipapp/viewModels/login/forgot_password_view_model.dart'; // Make sure you import the view model
import 'package:tipapp/views/login/confirm_password.dart';
import 'package:tipapp/widgets/errorBarSnack/notification_pop.dart';
import 'package:tipapp/widgets/log_with_text.dart';

class VerificationCodePage extends StatefulWidget {
  const VerificationCodePage({super.key});

  @override
  _VerificationCodePageState createState() => _VerificationCodePageState();
}

class _VerificationCodePageState extends State<VerificationCodePage> {
  final TextEditingController _codeController = TextEditingController();
  final TextEditingController cod1 = TextEditingController();
  final TextEditingController cod2 = TextEditingController();
  final TextEditingController cod3 = TextEditingController();
  final TextEditingController cod4 = TextEditingController();
  final TextEditingController cod5 = TextEditingController();
  final TextEditingController cod6 = TextEditingController();

  final FocusNode focusNode1 = FocusNode();
  final FocusNode focusNode2 = FocusNode();
  final FocusNode focusNode3 = FocusNode();
  final FocusNode focusNode4 = FocusNode();
  final FocusNode focusNode5 = FocusNode();
  final FocusNode focusNode6 = FocusNode();

  @override
  void dispose() {
    _codeController.dispose();
    cod1.dispose();
    cod2.dispose();
    cod3.dispose();
    cod4.dispose();
    cod5.dispose();
    cod6.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<ForgotPasswordViewModel>(
      builder: (context, forgotPasswordViewModel, child) {
        return Scaffold(
          resizeToAvoidBottomInset: false,
          appBar: AppBar(
            toolbarHeight: 28, //
            forceMaterialTransparency: true,
            leading: IconButton(
              icon: const Icon(Icons.arrow_back),
              onPressed: () {
                Navigator.pop(context);
              },
            ),
          ),
          body: LayoutBuilder(
            builder: (context, constraints) {
              final screenHeight = constraints.maxHeight;
              final screenWidth = constraints.maxWidth;
              final buttonWidth = screenWidth * 0.96;

              return SingleChildScrollView(
                padding: EdgeInsets.all(screenWidth * 0.05),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    const Center(
                      child: LogoWithText(),
                    ),
                    SizedBox(height: screenHeight * 0.03),
                    const Center(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: <Widget>[
                          Text(
                            'Forgot Password',
                            style: TextStyle(
                              fontSize: 20.0,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          SizedBox(height: 10.0),
                        ],
                      ),
                    ),
                    Center(
                      child: RichText(
                        textAlign: TextAlign.center,
                        text: const TextSpan(
                          children: [
                            TextSpan(
                              text:
                                  'We just sent a 6 digit OTP to your email.\n',
                              style: TextStyle(
                                fontSize: 15.0,
                                color: Color.fromARGB(255, 111, 111, 111),
                              ),
                            ),
                            TextSpan(
                              text: 'Enter code here to proceed.',
                              style: TextStyle(
                                fontSize: 15.0,
                                color: Color.fromARGB(255, 111, 111, 111),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(height: screenHeight * 0.03),
                    Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            myInputBox(
                                context, cod1, focusNode1, focusNode2, null),
                            myInputBox(context, cod2, focusNode2, focusNode3,
                                focusNode1),
                            myInputBox(context, cod3, focusNode3, focusNode4,
                                focusNode2),
                            myInputBox(context, cod4, focusNode4, focusNode5,
                                focusNode3),
                            myInputBox(context, cod5, focusNode5, focusNode6,
                                focusNode4),
                            myInputBox(
                                context, cod6, focusNode6, null, focusNode5),
                          ],
                        ),
                        SizedBox(height: screenHeight * 0.04),
                        Center(
                          child: SizedBox(
                            width: buttonWidth,
                            child: ElevatedButton(
                              onPressed: () async {
                                final otp = cod1.text +
                                    cod2.text +
                                    cod3.text +
                                    cod4.text +
                                    cod5.text +
                                    cod6.text;
                                try {
                                  if (otp.length == 6) {
                                    await forgotPasswordViewModel
                                        .verifyOTP(otp);
                                  }
                                  // Check if the widget is still mounted before using context
                                  if (!mounted) return;

                                  if (forgotPasswordViewModel.message != null) {
                                    final success =
                                        forgotPasswordViewModel.message;
                                    // Navigate to the home screen on successful sign-in
                                    Navigator.pushReplacement(
                                      context,
                                      MaterialPageRoute(
                                          builder: (context) =>
                                              const ConfirmPasswordPage()),
                                    );
                                    // Display an error message if sign-in fails
                                    ToastNotification.showSuccessToast(
                                        context, success!);
                                  } else {
                                    // Display an error message if sign-in fails
                                    ToastNotification.showErrorToast(
                                        context, "Otp send is failed");
                                  }
                                } catch (e) {
                                  if (kDebugMode) {
                                    print(e);
                                  }
                                }
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor:
                                    const Color.fromARGB(255, 0, 0, 0),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                              ),
                              child: const Padding(
                                padding: EdgeInsets.symmetric(vertical: 16.0),
                                child: Text(
                                  'Next',
                                  style: TextStyle(
                                      fontSize: 16.0, color: Colors.white),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: screenHeight * 0.01),
                    Center(
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Text(
                            'Didn’t get an OTP ?',
                            style: TextStyle(
                              fontSize: 15.0,
                              color: Color.fromARGB(255, 0, 0, 0),
                            ),
                          ),
                          TextButton(
                            onPressed: () async {
                              // Handle resend email action here
                              try {
                                await forgotPasswordViewModel.resendOTP();
                                // Check if the widget is still mounted before using context
                                if (!mounted) return;

                                if (forgotPasswordViewModel.message != null) {
                                  // Display an error message if sign-in fails
                                  ToastNotification.showSuccessToast(
                                      context, "Again send otp success");
                                } else {
                                  // Display an error message if sign-in fails
                                  ToastNotification.showErrorToast(
                                      context, "Again otp send is failed");
                                }
                              } catch (e) {
                                if (kDebugMode) {
                                  print(e);
                                }
                              }
                              if (kDebugMode) {
                                developer.log('Resend Email clicked');
                              }
                            },
                            style: TextButton.styleFrom(
                              foregroundColor:
                                  const Color.fromARGB(255, 54, 137, 219),
                              overlayColor: Colors.transparent,
                            ),
                            child: const Text(
                              'Resend OTP',
                              style: TextStyle(
                                fontSize: 15.0,
                                fontWeight: FontWeight.bold,
                                color: Color.fromARGB(255, 0, 0, 0),
                                decoration: TextDecoration.underline,
                                decorationColor: Color.fromARGB(255, 0, 0, 0),
                              ),
                            ),
                          ),
                        ],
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

  Widget myInputBox(
    BuildContext context,
    TextEditingController controller,
    FocusNode currentFocusNode,
    FocusNode? nextFocusNode,
    FocusNode? previousFocusNode,
  ) {
    return Container(
      height: 50,
      width: 52,
      decoration: BoxDecoration(
        border: Border.all(
          width: 1,
          color: const Color.fromARGB(255, 207, 197, 197),
        ),
        borderRadius: const BorderRadius.all(
          Radius.circular(8),
        ),
      ),
      child: TextField(
        cursorColor: const Color.fromARGB(255, 0, 0, 0),
        controller: controller,
        focusNode: currentFocusNode,
        maxLength: 1,
        textAlign: TextAlign.center,
        keyboardType: TextInputType.number,
        style: const TextStyle(fontSize: 22),
        decoration: InputDecoration(
          focusedBorder: OutlineInputBorder(
            borderSide: const BorderSide(
              color:
                  Color.fromARGB(255, 0, 0, 0), // Set the focused border color
              width: 1, // Ensure the border width matches the normal border
            ),
            borderRadius:
                BorderRadius.circular(8), // Ensure the border radius matches
          ),
          enabledBorder: OutlineInputBorder(
            borderSide: const BorderSide(
              color: Color.fromARGB(255, 207, 197, 197),
              width: 1,
            ),
            borderRadius: BorderRadius.circular(8),
          ),
          counterText: '',
          contentPadding: EdgeInsets.zero,
        ),
        onChanged: (value) {
          if (value.length == 1) {
            nextFocusNode?.requestFocus();
          } else if (value.isEmpty) {
            previousFocusNode?.requestFocus();
          }
        },
      ),
    );
  }
}
