import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tipapp/viewModels/login/login_view_model.dart';
import 'package:tipapp/viewModels/register/register_view_model.dart';
import 'package:tipapp/views/login/login.dart';
import 'package:tipapp/widgets/switchAccount/dialog_button.dart';

class SignOutDialog extends StatelessWidget {
  const SignOutDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: const Color(0xFFF8F7FF),
      content: Container(
        width: double.infinity,
        constraints: const BoxConstraints(maxWidth: 300),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            Image.asset(
              'lib/utils/home/popup.png', // Image used in popup
              height: 100,
              width: 100,
            ),
            const SizedBox(height: 16),
            const Text(
              'Do you really want to sign out?',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 18),
            ),
          ],
        ),
      ),
      actions: <Widget>[
        Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              DialogButton(
                context: context,
                label: 'Yes',
                backgroundColor: Colors.black,
                textColor: Colors.white,
                onPressed: () async {
                  await Provider.of<RegisterViewModel>(context, listen: false).signOut();
                  await Provider.of<LoginViewModel>(context, listen: false).signOut();
                  Navigator.of(context).pushReplacement(
                    MaterialPageRoute(builder: (context) => const LoginPage()),
                  );
                },
                isOutline: true,
              ),
              const SizedBox(height: 8),
              DialogButton(
                context: context,
                label: 'No',
                backgroundColor: Colors.white,
                textColor: Colors.black,
                onPressed: () {
                  Navigator.of(context).pop();
                },
                isOutline: true,
              ),
            ],
          ),
        ),
      ],
    );
  }

  // A function to show this dialog
  static void show(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) => const SignOutDialog(),
    );
  }
}
