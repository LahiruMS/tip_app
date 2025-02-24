import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:form_validator/form_validator.dart';
import 'package:tipapp/components/common/core/core.dart';
import 'package:tipapp/constants/constants.dart';
import 'package:tipapp/state/auth/sign_up/sign_up_bloc.dart';

class PasswordInput extends StatefulWidget {
  const PasswordInput({super.key});

  @override
  _PasswordInputState createState() => _PasswordInputState();
}

class _PasswordInputState extends State<PasswordInput> {
  bool _isPasswordValid = false;

  @override
  // Widget build(BuildContext context) {
  //   return BlocBuilder<SignUpBloc, SignUpState>(
  //     buildWhen: (previous, current) =>
  //         previous.passwordController != current.passwordController ||
  //         previous.showPassword != current.showPassword,
  //     builder: (context, state) {
  //       return Column(
  //         crossAxisAlignment: CrossAxisAlignment.start,
  //         children: [
  //           CustomInput(
  //             controller: state.passwordController,
  //             onChange: (value) {
  //               context.read<SignUpBloc>().add(ForceReload());
  //               setState(() {
  //                 _isPasswordValid = ValidationBuilder()
  //                         .regExp(
  //                             Regex.password,
  //                             AppLocalizations.of(context)!
  //                                 .passwordMustContainAtLeastOneUppercaseLetterOneLowercaseLetterOneNumberAndBeAtLeast8CharactersLong)
  //                         .build()(value) ==
  //                     null;
  //               });
  //             },
  //             placeholder: AppLocalizations.of(context)!.typeYourPassword,
  //             prefixIcon: const Icon(
  //               Icons.lock,
  //             ),
  //             suffixIcon: IconButton(
  //               icon: Icon(
  //                 !state.showPassword ? Icons.visibility_off : Icons.visibility,
  //                 color: const Color.fromARGB(255, 0, 0, 0),
  //               ),
  //               onPressed: () =>
  //                   context.read<SignUpBloc>().add(ToggleShowPassword()),
  //             ),
  //             obscureText: !state.showPassword,
  //             validator: ValidationBuilder(
  //                     requiredMessage:
  //                         AppLocalizations.of(context)!.pleaseEnterYourPassword)
  //                 .required()
  //                 .regExp(
  //                     Regex.password,
  //                     AppLocalizations.of(context)!
  //                         .passwordMustContainAtLeastOneUppercaseLetterOneLowercaseLetterOneNumberAndBeAtLeast8CharactersLong)
  //                 .build(),
  //             autovalidateMode: AutovalidateMode.onUserInteraction,
  //           ),
  //           if (_isPasswordValid)
  //             const Row(
  //               children: [
  //                 Icon(Icons.check, color: Colors.green, size: 12),
  //                 SizedBox(width: 8),
  //                 Text(
  //                   'Password is correct',
  //                   style: TextStyle(color: Colors.green, fontSize: 10),
  //                 ),
  //               ],
  //             ),
  //         ],
  //       );
  //     },
  //   );
  // }
  Widget build(BuildContext context) {
    return BlocBuilder<SignUpBloc, SignUpState>(
      buildWhen: (previous, current) =>
          previous.passwordController != current.passwordController ||
          previous.showPassword != current.showPassword,
      builder: (context, state) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CustomInput(
              controller: state.passwordController,
              onChange: (value) {
                context.read<SignUpBloc>().add(ForceReload());
                setState(() {
                  _isPasswordValid = ValidationBuilder()
                          .regExp(
                              Regex.password,
                              AppLocalizations.of(context)!
                                  .passwordMustContainAtLeastOneUppercaseLetterOneLowercaseLetterOneNumberAndBeAtLeast8CharactersLong)
                          .build()(value) ==
                      null;
                  if (_isPasswordValid) {
                    Future.delayed(const Duration(seconds: 3), () {
                      setState(() {
                        _isPasswordValid = false;
                      });
                    });
                  }
                });
              },
              placeholder: AppLocalizations.of(context)!.typeYourPassword,
              prefixIcon: const Icon(
                Icons.lock,
              ),
              suffixIcon: IconButton(
                icon: Icon(
                  !state.showPassword ? Icons.visibility_off : Icons.visibility,
                  color: const Color.fromARGB(255, 0, 0, 0),
                ),
                onPressed: () =>
                    context.read<SignUpBloc>().add(ToggleShowPassword()),
              ),
              obscureText: !state.showPassword,
              validator: ValidationBuilder(
                      requiredMessage:
                          AppLocalizations.of(context)!.pleaseEnterYourPassword)
                  .required()
                  .regExp(
                      Regex.password,
                      AppLocalizations.of(context)!
                          .passwordMustContainAtLeastOneUppercaseLetterOneLowercaseLetterOneNumberAndBeAtLeast8CharactersLong)
                  .build(),
              autovalidateMode: AutovalidateMode.onUserInteraction,
            ),
            if (_isPasswordValid)
              const Row(
                children: [
                  Icon(Icons.check, color: Colors.green, size: 12),
                  SizedBox(width: 8),
                  Text(
                    'Password is correct',
                    style: TextStyle(color: Colors.green, fontSize: 10),
                  ),
                ],
              ),
          ],
        );
      },
    );
  }
}
