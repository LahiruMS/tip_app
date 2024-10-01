// ignore_for_file: use_build_context_synchronously

import 'dart:io';

import 'package:flutter_svg/svg.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter/foundation.dart';
import 'package:tipapp/viewModels/login/login_view_model.dart'; // Import your ViewModel
import 'package:tipapp/views/development/development.dart';
import 'package:tipapp/viewModels/register/register_view_model.dart';
import 'package:tipapp/views/home/home.dart';
import 'package:tipapp/views/signUp/sign_up.dart';
import 'package:tipapp/widgets/log_with_text.dart';
import 'package:tipapp/views/login/reset_password.dart';
import 'package:tipapp/views/signUp/welcome_begin.dart';
import 'package:tipapp/viewModels/login/login_view_model.dart'; // Import your ViewModel
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:tipapp/widgets/errorBarSnack/notification_pop.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  _LoginPageState createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  bool _obscureText = true;
  bool isLoading = false;

  @override
  Widget build(BuildContext context) {
    return Consumer2<LoginViewModel, RegisterViewModel>(
      builder: (context, loginViewModel, registerViewModel, child) {
        return Scaffold(
          resizeToAvoidBottomInset: false,
          appBar: AppBar(
            toolbarHeight: 28, //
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
                                  'Welcome',
                                  style: TextStyle(
                                    fontSize: 20.0,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                SizedBox(height: screenHeight * 0.001),
                                RichText(
                                  textAlign: TextAlign.center,
                                  text: const TextSpan(
                                    children: [
                                      TextSpan(
                                        text:
                                            'Tip for the service you have received and\n',
                                        style: TextStyle(
                                          fontSize: 15.0,
                                          color: Color.fromARGB(
                                              255, 111, 111, 111),
                                        ),
                                      ),
                                      TextSpan(
                                        text: 'or leave Feedback',
                                        style: TextStyle(
                                          fontSize: 15.0,
                                          color: Color.fromARGB(
                                              255, 111, 111, 111),
                                        ),
                                      ),
                                    ],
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
                                  controller: _usernameController,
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
                                  ),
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
                                    prefixIcon: Container(
                                      padding: const EdgeInsets.all(
                                          14), // Adjust padding as needed
                                      child: SvgPicture.asset(
                                        'lib/utils/svg/password.svg',
                                        color: const Color.fromARGB(255, 0, 0,
                                            0), // Change color as needed
                                        fit: BoxFit.contain,
                                      ),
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
                                  validator: (value) {
                                    if (value!.isEmpty) {
                                      return 'Please enter your password';
                                    }
                                    return null;
                                  },
                                ),
                                Align(
                                  alignment: Alignment.centerRight,
                                  child: TextButton(
                                    onPressed: () {
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                            builder: (context) =>
                                                const ResetPasswordPage()),
                                      );
                                      if (kDebugMode) {
                                        print('Forgot password pressed');
                                      }
                                    },
                                    style: TextButton.styleFrom(
                                      foregroundColor: const Color.fromARGB(
                                          255, 111, 111, 111),
                                      overlayColor: Colors.transparent,
                                    ),
                                    child: const Text('Forgot Password?'),
                                  ),
                                ),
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
                                              await loginViewModel.login(
                                                _usernameController.text,
                                                _passwordController.text,
                                              );

                                              // Check if the widget is still mounted before using context
                                              if (!mounted) return;

                                              if (loginViewModel.authUser !=
                                                  null) {
                                                // Navigate to HomePage on successful login
                                                if (loginViewModel
                                                        .authUser!.role ==
                                                    "both") {
                                                  Navigator.pushReplacement(
                                                    context,
                                                    MaterialPageRoute(
                                                      builder: (context) =>
                                                          const WelcomeBeginPage(),
                                                    ),
                                                  );
                                                  // Show success notification
                                                  ToastNotification
                                                      .showSuccessToast(context,
                                                          "Login Success");
                                                } else {
                                                  var userType = loginViewModel
                                                      .authUser!.role;
                                                  Navigator.pushReplacement(
                                                    context,
                                                    MaterialPageRoute(
                                                      builder: (context) =>
                                                          HomePage(
                                                        userType: loginViewModel
                                                            .authUser!.role,
                                                        loginBoth: userType,
                                                      ),
                                                    ),
                                                  );
                                                  ToastNotification
                                                      .showSuccessToast(context,
                                                          "Login Success");
                                                }
                                              } else {
                                                if (loginViewModel
                                                        .errorMessage !=
                                                    null) {
                                                  final e = loginViewModel
                                                      .errorMessage;
                                                  ToastNotification
                                                      .showErrorToast(
                                                          context, e!);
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
                                              'Sign In',
                                              style: TextStyle(
                                                  fontSize: 16,
                                                  color: Colors.white),
                                            ),
                                    ),
                                  ),
                                ),
                                SizedBox(height: screenHeight * 0.01),
                                const Center(child: Text('Or')),
                                SizedBox(height: screenHeight * 0.01),

                                /// Facebook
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
                                              null) {
                                            final userSocialRole =
                                                registerViewModel
                                                    .socialResponse!.data.role;
                                            print(userSocialRole);
                                            // Check if the user is not registered
                                            if (userSocialRole ==
                                                "not_registered") {
                                              // Navigate to WelcomeBeginPage
                                              Navigator.pushReplacement(
                                                context,
                                                MaterialPageRoute(
                                                  builder: (context) =>
                                                      const WelcomeBeginPage(),
                                                ),
                                              );
                                              ToastNotification.showErrorToast(
                                                  context,
                                                  "Please complete registration");
                                            }
                                            // Check for registered roles
                                            else {
                                              // Navigate to the appropriate page based on the user's role
                                              if (userSocialRole == "both") {
                                                Navigator.pushReplacement(
                                                  context,
                                                  MaterialPageRoute(
                                                    builder: (context) =>
                                                        const WelcomeBeginPage(),
                                                  ),
                                                );
                                                ToastNotification
                                                    .showSuccessToast(context,
                                                        "Login Success");
                                              } else {
                                                Navigator.pushReplacement(
                                                  context,
                                                  MaterialPageRoute(
                                                    builder: (context) =>
                                                        HomePage(
                                                      userType: userSocialRole,
                                                      loginBoth: userSocialRole,
                                                    ),
                                                  ),
                                                );
                                                ToastNotification
                                                    .showSuccessToast(context,
                                                        "Google sign-in success");
                                              }
                                            }
                                          } else {
                                            Navigator.pushReplacement(
                                              context,
                                              MaterialPageRoute(
                                                builder: (context) {
                                                  return const WelcomeBeginPage();
                                                },
                                              ),
                                            );
                                          }
                                        } else {
                                          // Display an error message if sign-in fails
                                          ToastNotification.showErrorToast(
                                              context,
                                              "Facebook sign-in failed");
                                        }
                                      } catch (e) {
                                        // Handle any errors during sign-in
                                        ToastNotification.showErrorToast(
                                            context, "Facebook sign-in failed");
                                      }
                                    },
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: const Color.fromARGB(
                                          255, 229, 237, 255),
                                      shape: RoundedRectangleBorder(
                                          borderRadius:
                                              BorderRadius.circular(10)),
                                      elevation: 0,
                                    ).copyWith(
                                        overlayColor: WidgetStateProperty.all(
                                            Colors.transparent)),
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
                                            'Sign in with Facebook',
                                            style: TextStyle(
                                              fontSize: 16,
                                              color: Color.fromARGB(
                                                  255, 29, 91, 225),
                                            ),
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
                                        // Handle sign in with Apple
                                        try {
                                          await registerViewModel
                                              .signInWithApple();

                                          // Check if the widget is still mounted before using context
                                          if (!mounted) return;

                                          if (registerViewModel.firebaseUser !=
                                              null) {
                                            final email = registerViewModel
                                                .firebaseUser!.email;
                                            print(email);
                                            await registerViewModel
                                                .signSocialMapUp(email);
                                            print(registerViewModel
                                                .socialResponse);
                                            if (registerViewModel
                                                    .socialResponse !=
                                                null) {
                                              final userSocialRole =
                                                  registerViewModel
                                                      .socialResponse!
                                                      .data
                                                      .role;
                                              print(userSocialRole);
                                              // Check if the user is not registered
                                              if (userSocialRole ==
                                                  "not_registered") {
                                                // Navigate to WelcomeBeginPage
                                                Navigator.pushReplacement(
                                                  context,
                                                  MaterialPageRoute(
                                                    builder: (context) =>
                                                        const WelcomeBeginPage(),
                                                  ),
                                                );
                                                ToastNotification.showErrorToast(
                                                    context,
                                                    "Please complete registration");
                                              }
                                              // Check for registered roles
                                              else {
                                                // Navigate to the appropriate page based on the user's role
                                                if (userSocialRole == "both") {
                                                  Navigator.pushReplacement(
                                                    context,
                                                    MaterialPageRoute(
                                                      builder: (context) =>
                                                          const WelcomeBeginPage(),
                                                    ),
                                                  );
                                                  ToastNotification
                                                      .showSuccessToast(context,
                                                          "Login Success");
                                                } else {
                                                  Navigator.pushReplacement(
                                                    context,
                                                    MaterialPageRoute(
                                                      builder: (context) =>
                                                          HomePage(
                                                        userType:
                                                            userSocialRole,
                                                        loginBoth:
                                                            userSocialRole,
                                                      ),
                                                    ),
                                                  );
                                                  ToastNotification
                                                      .showSuccessToast(context,
                                                          "Google sign-in success");
                                                }
                                              }
                                            } else {
                                              Navigator.pushReplacement(
                                                context,
                                                MaterialPageRoute(
                                                  builder: (context) {
                                                    return const WelcomeBeginPage();
                                                  },
                                                ),
                                              );
                                            }
                                          } else {
                                            // Display an error message if sign-in fails
                                            ToastNotification.showErrorToast(
                                                context,
                                                "Apple sign-in failed");
                                          }
                                        } catch (e) {
                                          // Handle any errors during sign-in
                                          ToastNotification.showErrorToast(
                                              context, "Apple sign-in failed");
                                        }
                                      },
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor: const Color.fromARGB(
                                            255, 255, 255, 255),
                                        shape: RoundedRectangleBorder(
                                            borderRadius:
                                                BorderRadius.circular(10)),
                                        elevation: 0,
                                      ).copyWith(
                                          overlayColor: WidgetStateProperty.all(
                                              Colors.transparent)),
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
                                              'Sign in with Apple',
                                              style: TextStyle(
                                                fontSize: 16,
                                                color: Color.fromARGB(
                                                    255, 0, 0, 0),
                                              ),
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

                                /// Google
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
                                              null) {
                                            final userSocialRole =
                                                registerViewModel
                                                    .socialResponse!.data.role;
                                            print(userSocialRole);
                                            // Check if the user is not registered
                                            if (userSocialRole ==
                                                "not_registered") {
                                              // Navigate to WelcomeBeginPage
                                              Navigator.pushReplacement(
                                                context,
                                                MaterialPageRoute(
                                                  builder: (context) =>
                                                      const WelcomeBeginPage(),
                                                ),
                                              );
                                              ToastNotification.showErrorToast(
                                                  context,
                                                  "Please complete registration");
                                            }
                                            // Check for registered roles
                                            else {
                                              // Navigate to the appropriate page based on the user's role
                                              if (userSocialRole == "both") {
                                                Navigator.pushReplacement(
                                                  context,
                                                  MaterialPageRoute(
                                                    builder: (context) =>
                                                        const WelcomeBeginPage(),
                                                  ),
                                                );
                                                ToastNotification
                                                    .showSuccessToast(context,
                                                        "Login Success");
                                              } else {
                                                Navigator.pushReplacement(
                                                  context,
                                                  MaterialPageRoute(
                                                    builder: (context) =>
                                                        HomePage(
                                                      userType: userSocialRole,
                                                      loginBoth: userSocialRole,
                                                    ),
                                                  ),
                                                );
                                                ToastNotification
                                                    .showSuccessToast(context,
                                                        "Google sign-in success");
                                              }
                                            }
                                          } else {
                                            Navigator.pushReplacement(
                                              context,
                                              MaterialPageRoute(
                                                builder: (context) {
                                                  return const WelcomeBeginPage();
                                                },
                                              ),
                                            );
                                          }
                                        } else {
                                          // Display an error message if sign-in fails
                                          ToastNotification.showErrorToast(
                                              context, "Google sign-in failed");
                                        }
                                      } catch (e) {
                                        // Handle any errors during sign-in
                                        ToastNotification.showErrorToast(
                                            context, "Google sign-in failed");
                                      }
                                    },
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: const Color.fromARGB(
                                          255, 255, 237, 240),
                                      shape: RoundedRectangleBorder(
                                          borderRadius:
                                              BorderRadius.circular(10)),
                                      elevation: 0,
                                    ).copyWith(
                                        overlayColor: WidgetStateProperty.all(
                                            Colors.transparent)),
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
                                            'Sign in with Google',
                                            style: TextStyle(
                                              fontSize: 16,
                                              color: Color.fromARGB(
                                                  255, 221, 77, 66),
                                            ),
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
                                      'Don’t have any account yet?',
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
                                                  const SignUpPage()),
                                        );
                                      },
                                      style: TextButton.styleFrom(
                                        foregroundColor: const Color.fromARGB(
                                            255, 54, 137, 219),
                                        overlayColor: Colors.transparent,
                                      ),
                                      child: const Text(
                                        'Sign Up Here',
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
    _usernameController.dispose();
    _passwordController.dispose();
    super.dispose();
  }
}
