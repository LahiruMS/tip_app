import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tipapp/components/home/home.dart';
import 'package:tipapp/constants/constants.dart';
import 'package:tipapp/services/user/model/user_role.dart';
import 'package:tipapp/state/auth/auth_bloc.dart';
import 'package:tipapp/utils/size.dart';

import '../../../components/qr/service_provider/qr_code.dart';

class Portrait extends StatelessWidget {
  const Portrait({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(height: 30 * responsiveScaleFactor),
        const Welcome(),
        SizedBox(height: 30 * responsiveScaleFactor),
        // const QRAction(),
        // SizedBox(height: 30 * responsiveScaleFactor),
        BlocBuilder<AuthBloc, AuthState>(
          buildWhen: (previous, current) =>
              previous.activeRole != current.activeRole,
          builder: (context, state) {
            // Set the height based on the activeRole
            double sizeBoxHeight = state.activeRole == UserRole.SERVICE_PROVIDER
                ? 30 * responsiveScaleFactor
                : 48 * responsiveScaleFactor; // Adjust for TIPPER role

            return Column(
              children: [
                if (state.activeRole == UserRole.SERVICE_PROVIDER)
                  const QRCode()
                else
                  const QRAction(),
                SizedBox(height: sizeBoxHeight), // Dynamic SizedBox height
                const Row(
                  children: [
                    Expanded(child: TipAction()),
                    SizedBox(width: universalPadding),
                    Expanded(child: ReviewAction()),
                  ],
                ),
              ],
            );
          },
        ),
        const SizedBox(height: universalPadding),
      ],
    );
  }
}
