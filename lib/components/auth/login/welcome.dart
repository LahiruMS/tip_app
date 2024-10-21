import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:tipapp/config/themes/themes.dart';
import 'package:tipapp/utils/utils.dart';

class WelcomeText extends StatelessWidget {
  const WelcomeText({super.key});
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.05),
      child: Column(
        children: [
          Text(
            AppLocalizations.of(context)!.welcome,
            style: Theme.of(context).textTheme.headlineMedium!.copyWith(fontWeight: FontWeight.bold),
          ),
          SizedBox(height: screenHeight * 0.001),
          RichText(
            textAlign: TextAlign.center,
            text: TextSpan(
              children: [
                TextSpan(
                  text: AppLocalizations.of(context)!.tipForTheServiceYouReceivedAnd,
                  style: Theme.of(context).textTheme.titleSmallTeritary,
                ),
                TextSpan(
                  text: AppLocalizations.of(context)!.orLeaveFeedback,
                  style: Theme.of(context).textTheme.titleSmallTeritary,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
