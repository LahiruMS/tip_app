import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:tipapp/components/common/core/buttons/rounded_text_button/variants.dart';
import 'package:tipapp/components/common/core/core.dart';
import 'package:tipapp/constants/constants.dart';

class ActionButtons extends StatelessWidget {
  const ActionButtons({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: universalPadding),
      child: Column(
        children: [
          RoundedTextButton(
            AppLocalizations.of(context)!.withdraw,
            onPressed: () {
              Toast.info(AppLocalizations.of(context)!.thisFeatureIsCurrentlyInDevelopment);
            },
          ),
          const SizedBox(height: 8),
          RoundedTextButton(
            AppLocalizations.of(context)!.myWithdraws,
            type: ButtonType.secondary,
            onPressed: () {
              Toast.info(AppLocalizations.of(context)!.thisFeatureIsCurrentlyInDevelopment);
            },
          ),
          const SizedBox(height: universalPadding),
        ],
      ),
    );
  }
}
