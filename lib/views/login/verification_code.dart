import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:tip_app/views/login/confirm_password.dart';

class VerificationCodePage extends StatefulWidget {
  const VerificationCodePage({Key? key}) : super(key: key);

  @override
  _VerificationCodePageState createState() => _VerificationCodePageState();
}

class _VerificationCodePageState extends State<VerificationCodePage> {
  final TextEditingController _codeController = TextEditingController();
  bool _isValidCode = false; // Track if the entered code is valid
  TextEditingController cod1 = TextEditingController();
  TextEditingController cod2 = TextEditingController();
  TextEditingController cod3 = TextEditingController();
  TextEditingController cod4 = TextEditingController();

  @override
  void dispose() {
    _codeController.dispose();
    super.dispose();
  }

  // verification submitt function
  // void _verifyCode() {
  //   // Simulate verification logic (replace with actual verification logic)
  //   String enteredCode = _codeController.text.trim();
  //   String expectedCode = '1234'; // Example verification code
  //   if (enteredCode == expectedCode) {
  //     setState(() {
  //       _isValidCode = true;
  //     });

  //     // Navigate to confirm password page
  //     Navigator.push(
  //       context,
  //       MaterialPageRoute(builder: (context) => const ConfirmPasswordPage()),
  //     );
  //   } else {
  //     setState(() {
  //       _isValidCode = false;
  //     });
  //     // Handle invalid code scenario (show error message or retry)
  //     ScaffoldMessenger.of(context).showSnackBar(
  //       const SnackBar(
  //         content: Text('Invalid verification code. Please try again.'),
  //         duration: Duration(seconds: 2),
  //       ),
  //     );
  //   }
  // }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            const Text(
              'Check Your Mail',
              style: TextStyle(
                fontSize: 20.0,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10.0),
            const Text(
              'We sent a reset link to ranjith...@gmail.com. Enter the 4-digit code mentioned in the email.',
              style: TextStyle(
                fontSize: 16.0,
                color: Colors.grey,
              ),
            ),
            const SizedBox(height: 40.0),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                myInputBox(context, cod1),
                myInputBox(context, cod2),
                myInputBox(context, cod3),
                myInputBox(context, cod4),
              ],
            ),
            const SizedBox(height: 20.0),
            const Center(
              child: Text(
                '00.59',
                style: TextStyle(
                  fontSize: 16.0,
                  color: Colors.red,
                ),
              ),
            ),
            const SizedBox(height: 20.0),
            Center(
              child: SizedBox(
                width: double.infinity, // Button width expands to full width
                child: ElevatedButton(
                  onPressed: () {
                    // Navigate to reset password page
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const ConfirmPasswordPage()),
                    );

                    // Handle forgot password logic here
                    if (kDebugMode) {
                      final otp = cod1.text + cod2.text + cod3.text + cod4.text;
                      print('Otp,$otp');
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
                      'Verify',
                      style: TextStyle(fontSize: 16.0, color: Colors.white),
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 10.0),
            Center(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text(
                    'Haven’t got the Email yet?',
                    style: TextStyle(
                      fontSize: 14.0,
                      color: Colors.grey,
                    ),
                  ),
                  TextButton(
                    onPressed: () {
                      // Handle resend email action here
                      print('Resend Email clicked');
                    },
                    style: TextButton.styleFrom(
                      foregroundColor: const Color.fromARGB(255, 54, 137, 219),
                      overlayColor: Colors.transparent,
                    ),
                    child: const Text(
                      'Resend Email',
                      style: TextStyle(
                        fontSize: 14.0,
                        fontWeight: FontWeight.w400,
                        color: Color.fromARGB(255, 76, 140, 192), // Text color
                        decoration: TextDecoration.underline,
                        decorationColor: Color.fromARGB(255, 76, 140, 192), // Underline color matching text color
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

Widget myInputBox(BuildContext context, TextEditingController controller) {
  return Container(
    height: 50,
    width: 48,
    decoration: BoxDecoration(
      border: Border.all(
        width: 1,
        color: const Color.fromARGB(255, 224, 217, 217), // Change color to your desired color
      ),
      borderRadius: const BorderRadius.all(
        Radius.circular(10),
      ),
    ),
    child: TextField(
      controller: controller,
      maxLength: 1,
      textAlign: TextAlign.center,
      keyboardType: TextInputType.number,
      style: const TextStyle(fontSize: 22),
      decoration: const InputDecoration(
        border: InputBorder.none, // Remove underline
        counterText: '',
        contentPadding: EdgeInsets.zero,
      ),
      onChanged: (value) {
        if (value.length == 1) {
          FocusScope.of(context).nextFocus();
        }
      },
    ),
  );
}
