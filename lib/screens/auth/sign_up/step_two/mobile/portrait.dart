import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tipapp/components/auth/sign_up/step_two/step_two.dart';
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
                    key: state.step2FormKey,
                    child: const Column(
                      children: [
                        ProfileImageInput(),
                        SizedBox(height: 15),
                        Row(
                          children: [
                            Expanded(
                              child: FirstNameInput(),
                            ),
                            SizedBox(width: universalPadding),
                            Expanded(
                              child: LastNameInput(),
                            ),
                          ],
                        ),
                        SizedBox(height: 15),
                        AddressInput(),
                        SizedBox(height: 15),
                        DOBInput(),
                        SizedBox(height: 15),
                        PrimaryAction(),
                        SizedBox(height: universalPadding),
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
