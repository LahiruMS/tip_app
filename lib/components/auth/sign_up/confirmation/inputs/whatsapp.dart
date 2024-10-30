import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:tipapp/components/common/core/core.dart';
import 'package:tipapp/state/auth/sign_up/sign_up_bloc.dart';

class WhatsappInput extends StatelessWidget {
  const WhatsappInput({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SignUpBloc, SignUpState>(
      buildWhen: (previous, current) => previous.whatsappController != current.whatsappController || previous.editMode != current.editMode,
      builder: (context, state) {
        return PhoneInput(
          controller: state.whatsappController,
          placeholder: AppLocalizations.of(context)!.whatsapp,
          hint: AppLocalizations.of(context)!.notSpecifiedYet,
          readOnly: !state.editMode,
          floatingLabelBehavior: FloatingLabelBehavior.always,
        );
      },
    );
  }
}
