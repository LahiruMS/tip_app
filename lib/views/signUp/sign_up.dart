import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tipapp/viewModels/login/login_view_model.dart';
import 'package:tipapp/viewModels/register/register_view_model.dart';
import 'package:tipapp/views/development/development.dart';
import 'package:tipapp/views/login/login.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:tipapp/views/signUp/welcome_begin.dart';
import 'package:tipapp/widgets/errorBarSnack/notification_pop.dart';
import 'package:tipapp/widgets/log_with_text.dart';

class SignUpPage extends StatefulWidget {
  const SignUpPage({super.key});

  @override
  _LoginPageState createState() => _LoginPageState();
}

class _LoginPageState extends State<SignUpPage> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController =
      TextEditingController();
  bool _obscureText = true;
  bool _obscureText2 = true;
  String? _passwordError;
  String? _usernameError;
  bool isLoading = false;

  @override
  Widget build(BuildContext context) {
    return Consumer<RegisterViewModel>(
      builder: (context, registerViewModel, child) {
        return Scaffold(
          resizeToAvoidBottomInset: false,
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
            child: LayoutBuilder(
              builder: (context, constraints) {
                final screenHeight = constraints.maxHeight;
                final screenWidth = constraints.maxWidth;
                final buttonWidth = screenWidth * 0.96;

                return SingleChildScrollView(
                  child: Padding(
                    padding: EdgeInsets.all(screenWidth * 0),
                    child: Column(
                      children: [
                        const Center(
                          child: LogoWithText(),
                        ),
                        SizedBox(height: screenHeight * 0.01),
                        Padding(
                          padding: EdgeInsets.symmetric(
                              horizontal: screenWidth * 0.05),
                          child: Form(
                            key: _formKey,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: <Widget>[
                                const Text(
                                  'Create Account',
                                  style: TextStyle(
                                    fontSize: 20.0,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                SizedBox(height: screenHeight * 0.04),
                                TextFormField(
                                  cursorColor:
                                      const Color.fromARGB(255, 0, 0, 0),
                                  style: const TextStyle(
                                    color: Color.fromARGB(255, 0, 0,
                                        0), // Set the text color to black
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
                                        color: Color.fromARGB(255, 0, 0,
                                            0), // Set the focused border color
                                      ),
                                      borderRadius: BorderRadius.circular(10.0),
                                    ),
                                    contentPadding: const EdgeInsets.symmetric(
                                        vertical: 10.0),
                                    labelText: 'Type your email',
                                    labelStyle: const TextStyle(
                                      color: Color.fromARGB(255, 207, 197,
                                          197), // Set the label text color
                                    ),
                                    floatingLabelBehavior:
                                        FloatingLabelBehavior.never,
                                    prefixIcon: const Icon(
                                      Icons.email,
                                      color: Color.fromARGB(
                                          255, 0, 0, 0), // Set the icon color
                                    ),
                                    errorText: _usernameError,
                                  ),
                                  onChanged: (value) {
                                    setState(() {
                                      _usernameError = validateUsername(
                                          value); // Validate username
                                    });
                                  },
                                  validator: (value) => validateUsername(
                                      value), // Validate username
                                ),
                                SizedBox(height: screenHeight * 0.02),
                                TextFormField(
                                  cursorColor:
                                      const Color.fromARGB(255, 0, 0, 0),
                                  controller: _passwordController,
                                  obscureText: _obscureText,
                                  style: const TextStyle(
                                    color: Color.fromARGB(255, 0, 0,
                                        0), // Set the text color to black
                                  ),
                                  decoration: InputDecoration(
                                    contentPadding: const EdgeInsets.symmetric(
                                        vertical: 10.0),
                                    labelText: 'Type your password',
                                    labelStyle: const TextStyle(
                                      color: Color.fromARGB(255, 207, 197,
                                          197), // Set the label text color
                                    ),
                                    floatingLabelBehavior:
                                        FloatingLabelBehavior.never,
                                    prefixIcon: const Icon(
                                      Icons.lock,
                                      color: Color.fromARGB(
                                          255, 0, 0, 0), // Set the icon color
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
                                    errorText: _passwordError,
                                    suffixIcon: IconButton(
                                      icon: Icon(
                                        _obscureText
                                            ? Icons.visibility_off
                                            : Icons.visibility,
                                        color:
                                            const Color.fromARGB(255, 0, 0, 0),
                                      ),
                                      onPressed: () {
                                        setState(() {
                                          _obscureText = !_obscureText;
                                        });
                                      },
                                    ),
                                  ),
                                  onChanged: (value) {
                                    setState(() {
                                      _passwordError = validatePassword(value);
                                    });
                                  },
                                  validator: (value) => validatePassword(value),
                                ),
                                SizedBox(height: screenHeight * 0.02),
                                TextFormField(
                                  cursorColor:
                                      const Color.fromARGB(255, 0, 0, 0),
                                  controller: _confirmPasswordController,
                                  obscureText: _obscureText2,
                                  style: const TextStyle(
                                    color: Color.fromARGB(255, 0, 0,
                                        0), // Set the text color to black
                                  ),
                                  decoration: InputDecoration(
                                    contentPadding: const EdgeInsets.symmetric(
                                        vertical: 10.0),
                                    labelText: 'Confirm your password',
                                    labelStyle: const TextStyle(
                                      color: Color.fromARGB(255, 207, 197,
                                          197), // Set the label text color
                                    ),
                                    floatingLabelBehavior:
                                        FloatingLabelBehavior.never,
                                    prefixIcon: const Icon(
                                      Icons.lock,
                                      color: Color.fromARGB(
                                          255, 0, 0, 0), // Set the icon color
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
                                        color: Colors
                                            .red, // Set the error border color
                                      ),
                                      borderRadius: BorderRadius.circular(10.0),
                                    ),
                                    focusedErrorBorder: OutlineInputBorder(
                                      borderSide: const BorderSide(
                                        color: Colors
                                            .red, // Set the focused error border color
                                      ),
                                      borderRadius: BorderRadius.circular(10.0),
                                    ),
                                    suffixIcon: IconButton(
                                      icon: Icon(
                                        _obscureText2
                                            ? Icons.visibility_off
                                            : Icons.visibility,
                                        color:
                                            const Color.fromARGB(255, 0, 0, 0),
                                      ),
                                      onPressed: () {
                                        setState(() {
                                          _obscureText2 = !_obscureText2;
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
                                SizedBox(height: screenHeight * 0.04),
                                SizedBox(
                                  width: buttonWidth,
                                  child: ElevatedButton(
                                    onPressed: isLoading
                                        ? null
                                        : () async {
                                            setState(() {
                                              isLoading = true;
                                            });

                                            if (_formKey.currentState!
                                                .validate()) {
                                              _formKey.currentState!.save();

                                              final email =
                                                  _emailController.text;
                                              final password =
                                                  _passwordController.text;

                                              // Debug print
                                              if (kDebugMode) {
                                                print(
                                                    'Email: $email, Password: $password');
                                              }

                                              try {
                                                // Attempt to sign up using the provided credentials
                                                await registerViewModel.signUp(
                                                    email, password);

                                                // Check if the widget is still mounted before using context
                                                if (!mounted) return;

                                                // Check the response from the sign-up attempt
                                                if (registerViewModel
                                                        .authResponse !=
                                                    null) {
                                                  // Navigate to HomePage on successful sign-up
                                                  Navigator.pushReplacement(
                                                    context,
                                                    MaterialPageRoute(
                                                      builder: (context) =>
                                                          const WelcomeBeginPage(),
                                                    ),
                                                  );
                                                } else if (registerViewModel
                                                        .authErrorResponse!
                                                        .message ==
                                                    "An account with this email already exists") {
                                                  final message =
                                                      registerViewModel
                                                          .authErrorResponse!
                                                          .message;
                                                  // Sign-up failed, show an error message
                                                  ToastNotification
                                                      .showErrorToast(
                                                          context, message!);
                                                } else {
                                                  // Sign-up failed, show an error message
                                                  ToastNotification
                                                      .showErrorToast(context,
                                                          "Sign-Up failed");
                                                }
                                              } catch (e) {
                                                // Handle any errors that occur during the sign-up process
                                                if (kDebugMode) {
                                                  print('Sign-Up Error: $e');
                                                }
                                              }
                                            }

                                            setState(() {
                                              isLoading = false;
                                            });
                                          },
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor:
                                          const Color.fromARGB(255, 0, 0, 0),
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(12),
                                      ),
                                    ),
                                    child: Padding(
                                      padding: const EdgeInsets.symmetric(
                                          vertical: 16),
                                      child: isLoading
                                          ? const SizedBox(
                                              height: 16,
                                              width: 16,
                                              child: CircularProgressIndicator(
                                                color: Colors.white,
                                                strokeWidth: 2.0,
                                              ),
                                            )
                                          : const Text(
                                              'Sign Up',
                                              style: TextStyle(
                                                  fontSize: 16,
                                                  color: Colors.white),
                                            ),
                                    ),
                                  ),
                                ),
                                SizedBox(height: screenHeight * 0.01),
                                const Center(
                                  child: Text('Or'),
                                ),
                                SizedBox(height: screenHeight * 0.01),
                                SizedBox(
                                  width: buttonWidth,
                                  child: ElevatedButton(
                                    onPressed: () async {
                                      try {
                                        await registerViewModel
                                            .signInWithFacebook();

                                        // Check if the widget is still mounted before using context
                                        if (!mounted) return;

                                        if (registerViewModel.firebaseUser !=
                                            null) {
                                          final email = registerViewModel
                                              .firebaseUser!.email;
                                          await registerViewModel
                                              .signSocialMapUp(email);
                                          if (registerViewModel
                                                      .socialResponse !=
                                                  null &&
                                              registerViewModel.socialResponse!
                                                      .data.role ==
                                                  "not_registered") {
                                            // Navigate to the home screen on successful sign-in
                                            Navigator.pushReplacement(
                                              context,
                                              MaterialPageRoute(
                                                builder: (context) {
                                                  return const WelcomeBeginPage();
                                                },
                                              ),
                                            );
                                          } else if (registerViewModel
                                                      .socialResponse !=
                                                  null &&
                                              registerViewModel.socialResponse!
                                                      .data.role !=
                                                  "not_registered") {
                                            ToastNotification.showErrorToast(
                                                context, "Already Sign Up");
                                          }
                                        } else {
                                          // Display an error message if sign-in fails
                                          ToastNotification.showErrorToast(
                                              context,
                                              "Facebook sign-up failed");
                                        }
                                      } catch (e) {
                                        // Handle any errors during sign-in
                                        ToastNotification.showErrorToast(
                                            context, "Facebook sign-up failed");
                                      }
                                    },
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: const Color.fromARGB(
                                          255, 229, 237, 255),
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(10),
                                      ),
                                      elevation: 0,
                                    ).copyWith(
                                      overlayColor: WidgetStateProperty.all(
                                          Colors.transparent),
                                    ),
                                    child: const Padding(
                                      padding:
                                          EdgeInsets.symmetric(vertical: 16),
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          FaIcon(
                                            FontAwesomeIcons.facebookF,
                                            color: Color.fromARGB(
                                                255, 29, 91, 225),
                                          ),
                                          SizedBox(width: 15),
                                          Text(
                                            'Sign up with Facebook',
                                            style: TextStyle(
                                                fontSize: 16,
                                                color: Color.fromARGB(
                                                    255, 29, 91, 225)),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                                SizedBox(height: screenHeight * 0.01),
                                if (Platform.isIOS)
                                  SizedBox(
                                    width: buttonWidth,
                                    child: ElevatedButton(
                                      onPressed: () async {
                                        try {
                                          await registerViewModel
                                              .signInWithApple();

                                          // Check if the widget is still mounted before using context
                                          if (!mounted) return;

                                          if (registerViewModel.firebaseUser !=
                                              null) {
                                            final email = registerViewModel
                                                .firebaseUser!.email;
                                            await registerViewModel
                                                .signSocialMapUp(email);
                                            if (registerViewModel
                                                        .socialResponse !=
                                                    null &&
                                                registerViewModel
                                                        .socialResponse!
                                                        .data
                                                        .role ==
                                                    "not_registered") {
                                              // Navigate to the home screen on successful sign-in
                                              Navigator.pushReplacement(
                                                context,
                                                MaterialPageRoute(
                                                  builder: (context) {
                                                    return const WelcomeBeginPage();
                                                  },
                                                ),
                                              );
                                            } else if (registerViewModel
                                                        .socialResponse !=
                                                    null &&
                                                registerViewModel
                                                        .socialResponse!
                                                        .data
                                                        .role !=
                                                    "not_registered") {
                                              ToastNotification.showErrorToast(
                                                  context, "Already Sign Up");
                                            }
                                          } else {
                                            // Display an error message if sign-in fails
                                            ToastNotification.showErrorToast(
                                                context,
                                                "Apple sign-up failed");
                                          }
                                        } catch (e) {
                                          // Handle any errors during sign-in
                                          ToastNotification.showErrorToast(
                                              context, "Apple sign-up failed");
                                        }
                                      },
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor: const Color.fromARGB(
                                            255, 255, 255, 255),
                                        shape: RoundedRectangleBorder(
                                          borderRadius:
                                              BorderRadius.circular(10),
                                        ),
                                        elevation: 0,
                                      ).copyWith(
                                        overlayColor: WidgetStateProperty.all(
                                            Colors.transparent),
                                      ),
                                      child: const Padding(
                                        padding:
                                            EdgeInsets.symmetric(vertical: 16),
                                        child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          children: [
                                            FaIcon(
                                              FontAwesomeIcons.apple,
                                              color:
                                                  Color.fromARGB(255, 0, 0, 0),
                                            ),
                                            SizedBox(
                                                width:
                                                    25), // Add space between the icon and text
                                            Text(
                                              'Sign up with Apple',
                                              style: TextStyle(
                                                  fontSize: 16,
                                                  color: Color.fromARGB(
                                                      255, 0, 0, 0)),
                                            ),
                                            SizedBox(
                                                width:
                                                    25), // The space added to the right of the text
                                          ],
                                        ),
                                      ),
                                    ),
                                  ),
                                SizedBox(height: screenHeight * 0.01),
                                SizedBox(
                                  width: buttonWidth,
                                  child: ElevatedButton(
                                    onPressed: () async {
                                      try {
                                        await registerViewModel
                                            .signInWithGoogle();

                                        // Check if the widget is still mounted before using context
                                        if (!mounted) return;

                                        if (registerViewModel.firebaseUser !=
                                            null) {
                                          final email = registerViewModel
                                              .firebaseUser!.email;
                                          await registerViewModel
                                              .signSocialMapUp(email);
                                          if (registerViewModel
                                                      .socialResponse !=
                                                  null &&
                                              registerViewModel.socialResponse!
                                                      .data.role ==
                                                  "not_registered") {
                                            // Navigate to the home screen on successful sign-in
                                            Navigator.pushReplacement(
                                              context,
                                              MaterialPageRoute(
                                                builder: (context) {
                                                  return const WelcomeBeginPage();
                                                },
                                              ),
                                            );
                                          } else if (registerViewModel
                                                      .socialResponse !=
                                                  null &&
                                              registerViewModel.socialResponse!
                                                      .data.role !=
                                                  "not_registered") {
                                            ToastNotification.showErrorToast(
                                                context, "Already Sign Up");
                                          }
                                        } else {
                                          // Display an error message if sign-in fails
                                          ToastNotification.showErrorToast(
                                              context, "Google sign-up failed");
                                        }
                                      } catch (e) {
                                        // Handle any errors during sign-in
                                        ToastNotification.showErrorToast(
                                            context, "Google sign-up failed");
                                      }
                                    },
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: const Color.fromARGB(
                                          255, 255, 237, 240),
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(10),
                                      ),
                                      elevation: 0,
                                    ).copyWith(
                                      overlayColor: WidgetStateProperty.all(
                                          Colors.transparent),
                                    ),
                                    child: const Padding(
                                      padding:
                                          EdgeInsets.symmetric(vertical: 16),
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          FaIcon(
                                            FontAwesomeIcons.google,
                                            color: Color.fromARGB(
                                                255, 221, 77, 66),
                                          ),
                                          SizedBox(width: 12),
                                          Text(
                                            'Sign up with Google',
                                            style: TextStyle(
                                                fontSize: 16,
                                                color: Color.fromARGB(
                                                    255, 221, 77, 66)),
                                          ),
                                          SizedBox(width: 25),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                                SizedBox(height: screenHeight * 0.01),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    const Text(
                                      'Already have an account?',
                                      style: TextStyle(
                                        fontSize: 14.0,
                                        color: Colors.grey,
                                      ),
                                    ),
                                    TextButton(
                                      onPressed: () {
                                        Navigator.push(
                                          context,
                                          MaterialPageRoute(
                                              builder: (context) =>
                                                  const LoginPage()),
                                        );
                                      },
                                      style: TextButton.styleFrom(
                                        foregroundColor: const Color.fromARGB(
                                            255, 54, 137, 219),
                                        overlayColor: Colors.transparent,
                                      ),
                                      child: const Text(
                                        'Sign In Here',
                                        style: TextStyle(
                                          fontSize: 14.0,
                                          fontWeight: FontWeight.w400,
                                          color: Color.fromARGB(
                                              255, 0, 0, 0), // Text color
                                          decoration: TextDecoration.underline,
                                          decorationColor: Color.fromARGB(
                                              255,
                                              0,
                                              0,
                                              0), // Underline color matching text color
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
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

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }
}
