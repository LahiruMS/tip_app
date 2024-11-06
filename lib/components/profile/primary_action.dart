import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:tipapp/components/common/core/core.dart';
import 'package:tipapp/state/profile/profile_bloc.dart';

class PrimaryAction extends StatelessWidget {
  const PrimaryAction({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProfileBloc, ProfileState>(
      buildWhen: (previous, current) => previous.loading != current.loading || previous.editMode != current.editMode,
      builder: (context, state) {
        final profileBloc = context.read<ProfileBloc>();
        if (!state.editMode) return const SizedBox();
        return Column(
          children: [
            RoundedTextButton(
              AppLocalizations.of(context)!.update,
              loading: state.loading,
              disabled: state.loading,
              suffixIcon: !state.editMode ? Icons.logout : null,
              onPressed: () {
                profileBloc.add(FormSubmit(context));
              },
            ),
          ],
        );
      },
    );
  }
}
