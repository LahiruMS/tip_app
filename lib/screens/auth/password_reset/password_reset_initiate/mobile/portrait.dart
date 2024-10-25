import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tipapp/components/auth/password_reset/password_reset.dart';
import 'package:tipapp/components/common/branding.dart';
import 'package:tipapp/components/common/core/core.dart';
import 'package:tipapp/constants/constants.dart';
import 'package:tipapp/state/auth/password_reset/password_reset_bloc.dart';

class Portrait extends StatelessWidget {
  const Portrait({super.key});

  @override
  Widget build(BuildContext context) {
    return ResponsiveList(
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
              BlocBuilder<PasswordResetBloc, PasswordResetState>(
                buildWhen: (previous, current) => previous.formKey != current.formKey,
                builder: (context, state) {
                  return Form(
                    key: state.formKey,
                    child: const Column(
                      children: [
                        EmailInput(),
                        SizedBox(height: 25),
                        PrimaryAction(),
                      ],
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ],
    );
  }
}
