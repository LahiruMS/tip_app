import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:tipapp/components/common/core/core.dart';
import 'package:tipapp/state/auth/sign_up/sign_up_bloc.dart';

class PrimaryAction extends StatelessWidget {
  const PrimaryAction({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SignUpBloc, SignUpState>(
      buildWhen: (previous, current) => previous.loading != current.loading || previous.editMode != current.editMode,
      builder: (context, state) {
        final b = context.read<SignUpBloc>();
        return Column(
          children: [
            RoundedTextButton(
              state.editMode ? AppLocalizations.of(context)!.confirm : AppLocalizations.of(context)!.save,
              loading: state.loading,
              disabled: state.loading,
              onPressed: () {
                if (state.editMode) {
                  if (state.confirmationFormKey!.currentState!.validate()) {
                    b.add(ToggleEditMode());
                  }
                } else {
                  b.add(CompleteSignUp(context));
                }
              },
            ),
          ],
        );
      },
    );
  }
}
