import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:tipapp/config/themes/themes.dart';
import 'package:tipapp/components/auth/sign_up/confirmation/confirmation.dart';
import 'package:tipapp/components/common/branding.dart';
import 'package:tipapp/components/common/core/core.dart';
import 'package:tipapp/constants/constants.dart';
import 'package:tipapp/state/auth/sign_up/sign_up_bloc.dart';

class Portrait extends StatelessWidget {
  const Portrait({super.key});

  @override
  Widget build(BuildContext context) {
    return ResponsiveList(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: universalPadding),
          width: MediaQuery.of(context).size.width,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const Branding(),
              const SizedBox(height: 20),
              const PageTitle(),
              const SizedBox(height: 30),
              BlocBuilder<SignUpBloc, SignUpState>(
                buildWhen: (previous, current) => previous.step1FormKey != current.step1FormKey,
                builder: (context, state) {
                  return Form(
                    key: state.step1FormKey,
                    child: const Column(
                      children: [
                        EmailInput(),
                        SizedBox(height: 15),
                        PasswordInput(),
                        SizedBox(height: 15),
                        ConfirmPasswordInput(),
                        SizedBox(height: 15),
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
              const SignInPrompt(),
              const SizedBox(height: universalPadding),
            ],
          ),
        ),
      ],
    );
  }
}
