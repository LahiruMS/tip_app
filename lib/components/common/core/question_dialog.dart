import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:tipapp/components/common/core/buttons/buttons.dart';
import 'package:tipapp/components/common/core/buttons/rounded_text_button/variants.dart';
import 'package:tipapp/config/themes/themes.dart';
import 'package:tipapp/constants/constants.dart';

void showQuestionDialog(BuildContext context, {required String question, required Function(BuildContext context) onYes, required Function(BuildContext context) onNo}) {
  showDialog(
    context: context,
    builder: (BuildContext context) {
      return AlertDialog(
        backgroundColor: AppColors.background,
        content: Container(
          width: double.infinity,
          constraints: const BoxConstraints(maxWidth: 300),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              Image.asset(
                'assets/images/popup.png',
                height: 100,
                width: 100,
              ),
              const SizedBox(height: 16),
              Text(
                question,
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.headlineMediumSecondary,
              ),
            ],
          ),
        ),
        actions: <Widget>[
          Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                RoundedTextButton(
                  AppLocalizations.of(context)!.yes,
                  onPressed: () => onYes(context),
                  padding: const EdgeInsets.symmetric(horizontal: universalPadding, vertical: 8),
                ),
                const SizedBox(height: 10),
                RoundedTextButton(
                  AppLocalizations.of(context)!.no,
                  type: ButtonType.secondary,
                  onPressed: () => onNo(context),
                  padding: const EdgeInsets.symmetric(horizontal: universalPadding, vertical: 8),
                ),
              ],
            ),
          ),
        ],
      );
    },
  );
}
