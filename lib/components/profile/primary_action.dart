import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:tipapp/components/common/core/core.dart';
import 'package:tipapp/state/auth/auth_bloc.dart';
import 'package:tipapp/state/profile/profile_bloc.dart';

class PrimaryAction extends StatelessWidget {
  const PrimaryAction({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProfileBloc, ProfileState>(
      buildWhen: (previous, current) => previous.loading != current.loading || previous.editMode != current.editMode,
      builder: (context, state) {
        final authBloc = context.read<AuthBloc>();
        final profileBloc = context.read<ProfileBloc>();
        return Column(
          children: [
            RoundedTextButton(
              state.editMode ? AppLocalizations.of(context)!.update : AppLocalizations.of(context)!.signOut,
              loading: state.loading,
              disabled: state.loading,
              suffixIcon: !state.editMode ? Icons.logout : null,
              onPressed: () {
                if (state.editMode) {
                  profileBloc.add(FormSubmit(context));
                } else {
                  showQuestionDialog(
                    context,
                    question: AppLocalizations.of(context)!.doYouReallyWantToSignOut,
                    onYes: (context) {
                      authBloc.add(Logout(context));
                      Navigator.of(context).pop();
                    },
                    onNo: (context) => Navigator.of(context).pop(),
                  );
                }
              },
            ),
          ],
        );
      },
    );
  }
}
