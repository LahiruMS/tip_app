import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:tipapp/components/common/core/core.dart';
import 'package:tipapp/state/auth/password_reset/password_reset_bloc.dart';

class PrimaryAction extends StatelessWidget {
  const PrimaryAction({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<PasswordResetBloc, PasswordResetState>(
      buildWhen: (previous, current) => previous.emailController != current.emailController,
      builder: (context, state) {
        final b = context.read<PasswordResetBloc>();
        return Column(
          children: [
            RoundedTextButton(
              AppLocalizations.of(context)!.next,
              loading: state.loading,
              onPressed: () {
                b.add(FormSubmit(context));
              },
            ),
          ],
        );
      },
    );
  }
}
