import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tipapp/components/auth/sign_up/step_three/step_three.dart';
import 'package:tipapp/components/common/branding.dart';
import 'package:tipapp/constants/constants.dart';
import 'package:tipapp/state/auth/sign_up/sign_up_bloc.dart';

class Portrait extends StatelessWidget {
  const Portrait({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        const Branding(),
        const SizedBox(height: 20),
        const PageTitle(),
        const SizedBox(height: 30),
        BlocBuilder<SignUpBloc, SignUpState>(
          buildWhen: (previous, current) => previous.step3FormKey != current.step3FormKey,
          builder: (context, state) {
            return Form(
              key: state.step3FormKey,
              child: const Column(
                children: [
                  BankNameInput(),
                  SizedBox(height: 15),
                  AccountNumberInput(),
                  SizedBox(height: 15),
                  IBANInput(),
                  SizedBox(height: 15),
                  PrimaryAction(),
                  SizedBox(height: universalPadding),
                ],
              ),
            );
          },
        ),
      ],
    );
  }
}
