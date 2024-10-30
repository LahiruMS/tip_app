import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tipapp/components/auth/sign_up/confirmation/confirmation.dart';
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
        BlocBuilder<SignUpBloc, SignUpState>(
          buildWhen: (previous, current) => previous.confirmationFormKey != current.confirmationFormKey,
          builder: (context, state) {
            return Form(
              key: state.confirmationFormKey,
              child: const Column(
                children: [
                  ProfileImageInput(),
                  SizedBox(height: 30),
                  Row(
                    children: [
                      Expanded(child: FirstNameInput()),
                      SizedBox(width: universalPadding),
                      Expanded(child: LastNameInput()),
                    ],
                  ),
                  SizedBox(height: 15),
                  AddressInput(),
                  SizedBox(height: 15),
                  DOBInput(),
                  SizedBox(height: 15),
                  PhoneNumberInput(),
                  SizedBox(height: 15),
                  WhatsappInput(),
                  SizedBox(height: 15),
                  Row(
                    children: [
                      Expanded(child: CountryInput()),
                      SizedBox(width: universalPadding),
                      Expanded(child: CityInput()),
                    ],
                  ),
                  SizedBox(height: 15),
                  BioInput(),
                ],
              ),
            );
          },
        ),
        const SizedBox(height: 15),
        const PrimaryAction(),
        const SizedBox(height: 15),
      ],
    );
  }
}
