import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:tipapp/components/common/core/appbar.dart';
import 'package:tipapp/config/themes/themes.dart';
import 'package:tipapp/state/auth/auth_bloc.dart';
import 'package:tipapp/utils/utils.dart';

class TipsSent extends StatelessWidget {
  const TipsSent({super.key});
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.05),
      child: Column(
        children: [
          BlocBuilder<AuthBloc, AuthState>(
            buildWhen: (previous, current) => previous.currentUser!.totalTipsGiven != current.currentUser!.totalTipsGiven,
            builder: (context, state) {
              return Text(
                state.currentUser!.totalTipsGiven.toStringAsFixed(2),
                style: Theme.of(context).textTheme.headlineMedium!.copyWith(fontWeight: FontWeight.w600, fontSize: 30),
              );
            },
          ),
          SizedBox(height: screenHeight * 0.02),
          Text(
            AppLocalizations.of(context)!.totalTipsSent,
            style: Theme.of(context).textTheme.headlineSmallTeritary.copyWith(fontWeight: FontWeight.w400),
          ),
        ],
      ),
    );
  }
}
