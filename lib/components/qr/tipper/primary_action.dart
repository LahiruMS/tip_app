import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:tipapp/components/common/core/core.dart';
import 'package:tipapp/constants/constants.dart';
import 'package:tipapp/state/qr/qr_bloc.dart';

class PrimaryAction extends StatelessWidget {
  const PrimaryAction({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<QRBloc, QRState>(
        buildWhen: (previous, current) => previous.showScanner != current.showScanner,
        builder: (context, state) {
          return RoundedTextButton(
            state.showScanner ? AppLocalizations.of(context)!.backToHome : AppLocalizations.of(context)!.scanQRCode,
            onPressed: () {
              if (state.showScanner) {
                Navigator.of(context).pop();
              }
              context.read<QRBloc>().add(ToggleShowScanner());
            },
            padding: const EdgeInsets.symmetric(horizontal: universalPadding, vertical: 28),
            textStyle: Theme.of(context).textTheme.headlineMedium,
          );
        });
  }
}
