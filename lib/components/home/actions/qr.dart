import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tipapp/constants/constants.dart';
import 'package:tipapp/routes/routes.dart';
import 'package:tipapp/services/user/user.service.dart';
import 'package:tipapp/state/auth/auth_bloc.dart';
import 'package:tipapp/utils/size.dart';

class QRAction extends StatelessWidget {
  const QRAction({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AuthBloc, AuthState>(
      buildWhen: (previous, current) => previous.activeRole != current.activeRole,
      builder: (context, state) {
        return GestureDetector(
          onTap: () {
            Navigator.of(context).pushNamed(Routes.qr);
          },
          child: Container(
              width: screenWidth,
              padding: const EdgeInsets.all(universalPadding * 2),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(8),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.25),
                    spreadRadius: 1,
                    blurRadius: 5,
                    offset: const Offset(0, 3),
                  ),
                ],
              ),
              child: Column(
                children: [
                  Icon(
                    state.activeRole == UserRole.SERVICE_PROVIDER ? Icons.qr_code : Icons.qr_code_scanner_sharp,
                    size: screenWidth * 0.6,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    state.activeRole == UserRole.SERVICE_PROVIDER ? AppLocalizations.of(context)!.showQRCode : AppLocalizations.of(context)!.scanQRCode,
                    style: Theme.of(context).textTheme.headlineLarge!.copyWith(fontWeight: FontWeight.bold),
                  ),
                ],
              )),
        );
      },
    );
  }
}
