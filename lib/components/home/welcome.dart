import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:tipapp/components/common/common.dart';
import 'package:tipapp/state/auth/auth_bloc.dart';
import 'package:tipapp/state/global/global_bloc.dart';

class Welcome extends StatelessWidget {
  const Welcome({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        BlocBuilder<AuthBloc, AuthState>(
            buildWhen: (previous, current) => previous.activeRole != current.activeRole,
            builder: (context, state) {
              return Text(
                "${AppLocalizations.of(context)!.welcome} ${state.activeRole?.localizedValue() ?? ""}!",
                style: Theme.of(context).textTheme.titleMedium!.copyWith(fontWeight: FontWeight.bold),
              );
            }),
        const SizedBox(height: 15),
        BlocBuilder<GlobalBloc, GlobalState>(
            buildWhen: (previous, current) => previous.version != current.version,
            builder: (context, state) {
              return Branding(
                text: "${AppLocalizations.of(context)!.tipApp} V ${state.version}",
                textStyle: Theme.of(context).textTheme.bodySmall!.copyWith(fontWeight: FontWeight.bold),
              );
            }),
      ],
    );
  }
}
