import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:tipapp/config/secrets.dart';
import 'package:tipapp/constants/constants.dart';
import 'package:tipapp/services/user/user.service.dart';
import 'package:tipapp/state/auth/auth_bloc.dart';
import 'package:tipapp/utils/size.dart';

import '../../../config/themes/colors.dart';
import '../../../routes/routes.dart';

class QRAction extends StatefulWidget {
  const QRAction({super.key});

  @override
  State<QRAction> createState() => _QRActionState();
}

class _QRActionState extends State<QRAction> {
  final GlobalKey _qrKey = GlobalKey();

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AuthBloc, AuthState>(
      buildWhen: (previous, current) =>
          previous.activeRole != current.activeRole,
      builder: (context, state) {
        return Container(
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
                SizedBox(
                  width: screenWidth * 0.6,
                  height: screenWidth * 0.65,
                  child: state.activeRole == UserRole.SERVICE_PROVIDER
                      ? RepaintBoundary(
                          key: _qrKey,
                          child: Container(
                            decoration: BoxDecoration(
                              color: Colors.white,
                              border: Border.all(
                                color: Colors
                                    .black, // Set the border color to black
                                width: 2.0, // Adjust the border width as needed
                              ),
                            ),
                            child: ShaderMask(
                              shaderCallback: (bounds) {
                                return const LinearGradient(
                                  colors: [
                                    AppColors.systemBrown,
                                    AppColors.systemRedcolor,
                                    AppColors.systemRed
                                  ],
                                  begin: Alignment.topCenter,
                                  end: Alignment.bottomCenter,
                                ).createShader(bounds);
                              },
                              blendMode: BlendMode.srcIn,
                              child: QrImageView(
                                data:
                                    "${Secrets.webUrl}/tip-provider/tip/${context.read<AuthBloc>().state.currentUser!.keyCloakID}",
                                version: QrVersions.auto,
                                size: 225.0,
                                embeddedImageStyle: const QrEmbeddedImageStyle(
                                  size: Size(80, 90),
                                ),
                                errorCorrectionLevel: QrErrorCorrectLevel.H,
                              ),
                            ),
                          ),
                        )
                      : GestureDetector(
                    onTap: () {
                      Navigator.of(context).pushNamed(Routes.qr);
                    },
                        child: Image.asset(
                            "assets/images/qr-scan.png",
                          ),
                      ),
                ),
                const SizedBox(height: 18),
                Text(
                  "Scan QR Code",
                  style: Theme.of(context).textTheme.headlineLarge!.copyWith(fontWeight: FontWeight.bold),
                ),
              ],
            ));
      },
    );
  }
}
