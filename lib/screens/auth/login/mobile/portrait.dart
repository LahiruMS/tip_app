import 'package:flutter/material.dart';
import 'package:tipapp/components/auth/login/login.dart';
import 'package:tipapp/components/common/branding.dart';
import 'package:tipapp/components/common/core/core.dart';
import 'package:tipapp/utils/size.dart';

class Portrait extends StatelessWidget {
  const Portrait({super.key});

  @override
  Widget build(BuildContext context) {
    return ResponsiveList(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        SizedBox(height: MediaQuery.of(context).size.height * (isSmallScreen ? 0.07 : 0.12)),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 17),
          width: MediaQuery.of(context).size.width,
          child: const Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Branding(),
              SizedBox(height: 10),
              WelcomeText(),
              // EmailInput(),
              // SizedBox(height: 15),
              // PasswordInput(),
              // SizedBox(height: 20),
              // SubmitButton(),
              // SizedBox(height: 4),
            ],
          ),
        ),
        const Column(
          children: [
            ForgotPasswordPrompt(),
            SizedBox(height: 4),
            // SocialLoginOrText(),
            // SizedBox(height: 20),
            // SocialLogin(),
            SignUpPrompt(),
          ],
        ),
      ],
    );
  }
}
