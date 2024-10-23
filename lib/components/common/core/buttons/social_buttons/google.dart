import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:tipapp/components/common/core/buttons/buttons.dart';

class GoogleButton extends StatelessWidget {
  final bool? signIn;
  final bool? loading;
  final VoidCallback onPressed;
  const GoogleButton({super.key, this.signIn = true, this.loading = false, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return RoundedTextButton(
      signIn! ? AppLocalizations.of(context)!.signInWithGoogle : AppLocalizations.of(context)!.signUpWithGoogle,
      color: const Color.fromARGB(255, 255, 237, 240),
      textColor: const Color.fromARGB(255, 221, 77, 66),
      prefixIcon: FontAwesomeIcons.google,
      loading: loading,
      onPressed: onPressed,
    );
  }
}
