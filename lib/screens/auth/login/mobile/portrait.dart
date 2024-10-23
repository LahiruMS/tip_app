import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:tipapp/config/themes/themes.dart';
import 'package:tipapp/components/auth/login/login.dart';
import 'package:tipapp/components/common/branding.dart';
import 'package:tipapp/components/common/core/core.dart';
import 'package:tipapp/constants/constants.dart';
import 'package:tipapp/state/auth/login/login_bloc.dart';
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
          padding: const EdgeInsets.symmetric(horizontal: universalPadding),
          width: MediaQuery.of(context).size.width,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const Branding(),
              const SizedBox(height: 20),
              const WelcomeText(),
              const SizedBox(height: 30),
              BlocBuilder<LoginBloc, LoginState>(
                buildWhen: (previous, current) => previous.formKey != current.formKey,
                builder: (context, state) {
                  return Form(
                    key: state.formKey,
                    child: const Column(
                      children: [
                        EmailInput(),
                        SizedBox(height: 15),
                        PasswordInput(),
                        ForgotPasswordPrompt(),
                        PrimaryAction(),
                      ],
                    ),
                  );
                },
              ),
              const SizedBox(height: 8),
              Text(
                AppLocalizations.of(context)!.or,
                style: Theme.of(context).textTheme.bodyMediumSecondary,
              ),
              const SizedBox(height: 8),
              const SocialActions(),
              const SizedBox(height: 4),
              const SignUpPrompt(),
            ],
          ),
        ),
      ],
    );
  }
}
