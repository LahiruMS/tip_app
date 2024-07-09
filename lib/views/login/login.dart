import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:tip_app/views/login/reset_password.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({Key? key}) : super(key: key);

  @override
  _LoginPageState createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  bool _obscureText = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              Image.asset(
                'lib/utils/login/login.png', // Ensure this path is correct
                width: 120, // Adjust the size as needed
                height: 120, // Adjust the size as needed
              ),
              const Text(
                'the Tipping app',
                style: TextStyle(
                  fontSize: 20.0,
                  fontWeight: FontWeight.w800,
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(15.0),
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: <Widget>[
                      const Text(
                        'Welcome',
                        style: TextStyle(
                          fontSize: 20.0,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const Text(
                        'Tipp for the service you have received and',
                        style: TextStyle(
                          fontSize: 15.0,
                          fontWeight: FontWeight.w200,
                        ),
                      ),
                      const Text(
                        'or leave Feedback',
                        style: TextStyle(
                          fontSize: 15.0,
                          fontWeight: FontWeight.w200,
                        ),
                      ),
                      const SizedBox(height: 5.0),
                      TextFormField(
                        controller: _usernameController,
                        decoration: InputDecoration(
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10.0),
                          ),
                        ),
                        validator: (value) {
                          if (value!.isEmpty) {
                            return 'Please enter your username';
                          }
                          return null;
                        },
                        onSaved: (value) {
                          _usernameController.text = value!;
                        },
                      ),
                      const SizedBox(height: 15.0),
                      TextFormField(
                        controller: _passwordController,
                        decoration: InputDecoration(
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10.0),
                          ),
                          suffixIcon: IconButton(
                            icon: Icon(
                              _obscureText ? Icons.visibility_off : Icons.visibility,
                              color: const Color.fromARGB(255, 224, 217, 217), // Change to your desired color
                            ),
                            onPressed: () {
                              setState(() {
                                _obscureText = !_obscureText;
                              });
                            },
                          ),
                        ),
                        obscureText: _obscureText,
                        validator: (value) {
                          if (value!.isEmpty) {
                            return 'Please enter your password';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 16.0),
                      Align(
                        alignment: Alignment.centerRight,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            TextButton(
                              onPressed: () {
                                // Navigate to reset password page
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(builder: (context) => const ResetPasswordPage()),
                                );

                                // Handle forgot password logic here
                                if (kDebugMode) {
                                  print('Forgot password pressed');
                                }
                              },
                              style: TextButton.styleFrom(
                                foregroundColor: const Color.fromARGB(255, 174, 175, 177),
                                overlayColor: Colors.transparent,
                              ),
                              child: const Text('Forgot Password?'),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 16.0),
                      Center(
                        child: SizedBox(
                          width: MediaQuery.of(context).size.width,
                          child: ElevatedButton(
                            onPressed: () {
                              if (_formKey.currentState!.validate()) {
                                _formKey.currentState!.save();
                                // Handle login logic here
                                final username = _usernameController.text;
                                final password = _passwordController.text;
                                if (kDebugMode) {
                                  print('Username: $username, Password: $password');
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
                              padding: EdgeInsets.symmetric(vertical: 16),
                              child: Text(
                                'Sign In',
                                style: TextStyle(fontSize: 16, color: Colors.white),
                              ),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 16.0),
                      const Center(
                        child: Text('Or'),
                      ),
                      const SizedBox(height: 16.0),
                      Center(
                        child: SizedBox(
                          width: MediaQuery.of(context).size.width,
                          child: ElevatedButton(
                            onPressed: () {
                              if (_formKey.currentState!.validate()) {
                                _formKey.currentState!.save();
                                // Handle login logic here
                                final username = _usernameController.text;
                                final password = _passwordController.text;
                                if (kDebugMode) {
                                  print('Username: $username, Password: $password');
                                }
                              }
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color.fromARGB(255, 229, 237, 255),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                            child: const Padding(
                              padding: EdgeInsets.symmetric(vertical: 16),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  FaIcon(
                                    FontAwesomeIcons.facebookF,
                                    color: Color.fromARGB(255, 29, 91, 225),
                                  ),
                                  SizedBox(width: 15), // Space between the icon and the text
                                  Text(
                                    'Sign in with Facebook',
                                    style: TextStyle(fontSize: 16, color: Color.fromARGB(255, 29, 91, 225)),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 16.0),
                      Center(
                        child: SizedBox(
                          width: MediaQuery.of(context).size.width,
                          child: ElevatedButton(
                            onPressed: () {
                              if (_formKey.currentState!.validate()) {
                                _formKey.currentState!.save();
                                // Handle login logic here
                                final username = _usernameController.text;
                                final password = _passwordController.text;
                                if (kDebugMode) {
                                  print('Username: $username, Password: $password');
                                }
                              }
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color.fromARGB(255, 255, 255, 255),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                            child: const Padding(
                              padding: EdgeInsets.symmetric(vertical: 16),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  FaIcon(
                                    FontAwesomeIcons.apple,
                                    color: Color.fromARGB(255, 0, 0, 0),
                                  ),
                                  SizedBox(width: 45), // Space between the icon and the text
                                  Text(
                                    'Sign in with Apple',
                                    style: TextStyle(fontSize: 16, color: Color.fromARGB(255, 0, 0, 0)),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 16.0),
                      Center(
                        child: SizedBox(
                          width: MediaQuery.of(context).size.width,
                          child: ElevatedButton(
                            onPressed: () {
                              if (_formKey.currentState!.validate()) {
                                _formKey.currentState!.save();
                                // Handle login logic here
                                final username = _usernameController.text;
                                final password = _passwordController.text;
                                if (kDebugMode) {
                                  print('Username: $username, Password: $password');
                                }
                              }
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color.fromARGB(255, 255, 237, 240),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                            child: const Padding(
                              padding: EdgeInsets.symmetric(vertical: 16),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  FaIcon(
                                    FontAwesomeIcons.google,
                                    color: Color.fromARGB(255, 221, 77, 66),
                                  ),
                                  SizedBox(width: 35), // Space between the icon and the text
                                  Text(
                                    'Sign in with Google',
                                    style: TextStyle(fontSize: 16, color: Color.fromARGB(255, 221, 77, 66)),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 16.0),
                      Center(
                        child: Row(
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
                                // Handle resend email action here
                                print('Don’t have any account yet?');
                              },
                              style: TextButton.styleFrom(
                                foregroundColor: const Color.fromARGB(255, 54, 137, 219),
                                overlayColor: Colors.transparent,
                              ),
                              child: const Text(
                                'Sign Up Here',
                                style: TextStyle(
                                  fontSize: 14.0,
                                  fontWeight: FontWeight.w400,
                                  color: Color.fromARGB(255, 0, 0, 0), // Text color
                                  decoration: TextDecoration.underline,
                                  decorationColor: Color.fromARGB(255, 0, 0, 0), // Underline color matching text color
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 16.0),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
