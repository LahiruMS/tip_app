import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tipapp/viewModels/login/forgot_password_view_model.dart';
import 'package:tipapp/views/login/login.dart';
import 'package:tipapp/widgets/errorBarSnack/notification_pop.dart';
import 'package:tipapp/widgets/log_with_text.dart';

class ConfirmPasswordPage extends StatefulWidget {
  const ConfirmPasswordPage({super.key});

  @override
  _ConfirmPasswordPageState createState() => _ConfirmPasswordPageState();
}

class _ConfirmPasswordPageState extends State<ConfirmPasswordPage> {
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController =
      TextEditingController();
  final _formKey = GlobalKey<FormState>();
  bool _obscureText = true;

  @override
  void dispose() {
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final forgotPasswordViewModel =
        Provider.of<ForgotPasswordViewModel>(context);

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
            padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.05),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Center(
                    child: LogoWithText(),
                  ),
                  SizedBox(height: screenHeight * 0.03),
                  const Center(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: <Widget>[
                        Text(
                          'Reset Password',
                          style: TextStyle(
                            fontSize: 20.0,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        SizedBox(height: 15.0),
                      ],
                    ),
                  ),
                  SizedBox(height: screenHeight * 0.02),
                  TextFormField(
                    cursorColor: const Color.fromARGB(255, 0, 0, 0),
                    controller: _passwordController,
                    obscureText: _obscureText,
                    style: const TextStyle(
                      color: Color.fromARGB(
                          255, 0, 0, 0), // Set the text color to black
                    ),
                    decoration: InputDecoration(
                      contentPadding:
                          const EdgeInsets.symmetric(vertical: 10.0),
                      labelText: 'Type your new password',
                      labelStyle: const TextStyle(
                        color: Color.fromARGB(
                            255, 207, 197, 197), // Set the label text color
                      ),
                      floatingLabelBehavior: FloatingLabelBehavior.never,
                      prefixIcon: const Icon(
                        Icons.lock,
                        color:
                            Color.fromARGB(255, 0, 0, 0), // Set the icon color
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10.0),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderSide: const BorderSide(
                          color: Color.fromARGB(255, 175, 174,
                              174), // Set the enabled border color
                        ),
                        borderRadius: BorderRadius.circular(10.0),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderSide: const BorderSide(
                          color: Colors
                              .black, // Set the focused border color to black
                        ),
                        borderRadius: BorderRadius.circular(10.0),
                      ),
                      errorBorder: OutlineInputBorder(
                        borderSide: const BorderSide(
                          color: Colors.red, // Set the error border color
                        ),
                        borderRadius: BorderRadius.circular(10.0),
                      ),
                      errorMaxLines: 3,
                      focusedErrorBorder: OutlineInputBorder(
                        borderSide: const BorderSide(
                          color:
                              Colors.red, // Set the focused error border color
                        ),
                        borderRadius: BorderRadius.circular(10.0),
                      ),
                      suffixIcon: IconButton(
                        icon: Icon(
                          _obscureText
                              ? Icons.visibility_off
                              : Icons.visibility,
                          color: const Color.fromARGB(255, 0, 0, 0),
                        ),
                        onPressed: () {
                          setState(() {
                            _obscureText = !_obscureText;
                          });
                        },
                      ),
                    ),
                    validator: (value) {
                      if (value!.isEmpty) {
                        return 'Please enter your password';
                      }
                      // Check minimum length
                      if (value.length < 6) {
                        return 'Password must be at least 6 characters long';
                      }
                      // Check if it contains at least one uppercase letter
                      if (!RegExp(r'^(?=.*[A-Z])').hasMatch(value)) {
                        return 'Password must contain at least one uppercase letter';
                      }
                      // Check if it contains at least one lowercase letter
                      if (!RegExp(r'^(?=.*[a-z])').hasMatch(value)) {
                        return 'Password must contain at least one lowercase letter';
                      }
                      // Check if it contains at least one number
                      if (!RegExp(r'^(?=.*\d)').hasMatch(value)) {
                        return 'Password must contain at least one number';
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: screenHeight * 0.02),
                  TextFormField(
                    cursorColor: const Color.fromARGB(255, 0, 0, 0),
                    controller: _confirmPasswordController,
                    obscureText: _obscureText,
                    style: const TextStyle(
                      color: Color.fromARGB(
                          255, 0, 0, 0), // Set the text color to black
                    ),
                    decoration: InputDecoration(
                      contentPadding:
                          const EdgeInsets.symmetric(vertical: 10.0),
                      labelText: 'Confirm your password',
                      labelStyle: const TextStyle(
                        color: Color.fromARGB(
                            255, 207, 197, 197), // Set the label text color
                      ),
                      floatingLabelBehavior: FloatingLabelBehavior.never,
                      prefixIcon: const Icon(
                        Icons.lock,
                        color:
                            Color.fromARGB(255, 0, 0, 0), // Set the icon color
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10.0),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderSide: const BorderSide(
                          color: Color.fromARGB(255, 175, 174,
                              174), // Set the enabled border color
                        ),
                        borderRadius: BorderRadius.circular(10.0),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderSide: const BorderSide(
                          color: Colors
                              .black, // Set the focused border color to black
                        ),
                        borderRadius: BorderRadius.circular(10.0),
                      ),
                      errorBorder: OutlineInputBorder(
                        borderSide: const BorderSide(
                          color: Colors.red, // Set the error border color
                        ),
                        borderRadius: BorderRadius.circular(10.0),
                      ),
                      focusedErrorBorder: OutlineInputBorder(
                        borderSide: const BorderSide(
                          color:
                              Colors.red, // Set the focused error border color
                        ),
                        borderRadius: BorderRadius.circular(10.0),
                      ),
                      suffixIcon: IconButton(
                        icon: Icon(
                          _obscureText
                              ? Icons.visibility_off
                              : Icons.visibility,
                          color: const Color.fromARGB(255, 0, 0, 0),
                        ),
                        onPressed: () {
                          setState(() {
                            _obscureText = !_obscureText;
                          });
                        },
                      ),
                    ),
                    validator: (value) {
                      if (value!.isEmpty) {
                        return 'Please confirm your password';
                      }
                      if (value != _passwordController.text) {
                        return 'Passwords do not match';
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: screenHeight * 0.02),
                  Center(
                    child: SizedBox(
                      width: buttonWidth,
                      child: ElevatedButton(
                        onPressed: () async {
                          if (_formKey.currentState!.validate()) {
                            try {
                              // Call resetPassword method from ForgotPasswordViewModel
                              await forgotPasswordViewModel.resetPassword(
                                _passwordController.text,
                              );

                              // Check if the widget is still mounted before using context
                              if (!mounted) return;

                              if (forgotPasswordViewModel.message != null) {
                                final success = forgotPasswordViewModel.message;
                                // Navigate to the login screen on successful password reset
                                Navigator.pushReplacement(
                                  context,
                                  MaterialPageRoute(
                                      builder: (context) => const LoginPage()),
                                );
                                // Display a success message if password reset is successful
                                ToastNotification.showSuccessToast(
                                    context, success!);
                              } else {
                                // Display an error message if password reset fails
                                ToastNotification.showErrorToast(
                                    context, "Password reset failed");
                              }
                            } catch (e) {
                              // Handle any errors that occur during password reset
                              if (kDebugMode) {
                                print(e);
                              }
                            }
                          }
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color.fromARGB(255, 0, 0, 0),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: const Padding(
                          padding: EdgeInsets.symmetric(vertical: 16.0),
                          child: Text(
                            'Reset Password',
                            style:
                                TextStyle(fontSize: 16.0, color: Colors.white),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
