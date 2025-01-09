import 'dart:io';
import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:flutter_svg/svg.dart';
import 'package:image_gallery_saver/image_gallery_saver.dart';
import 'package:path_provider/path_provider.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:share_plus/share_plus.dart';
import 'package:tipapp/components/common/core/core.dart';
import 'package:tipapp/config/secrets.dart';
import 'package:tipapp/state/auth/auth_bloc.dart';
import 'package:tipapp/utils/utils.dart';

class QRCode extends StatefulWidget {
  const QRCode({super.key});

  @override
  State<QRCode> createState() => _QRCodeState();
}

class _QRCodeState extends State<QRCode> {
  final GlobalKey _qrKey = GlobalKey();

  // Function to capture QR image and save to a file
  Future<void> _shareQRCode() async {
    try {
      // Capture the QR code from the RepaintBoundary
      final RenderRepaintBoundary boundary =
          _qrKey.currentContext!.findRenderObject() as RenderRepaintBoundary;
      final image = await boundary.toImage();
      final byteData = await image.toByteData(format: ImageByteFormat.png);
      final bytes = byteData!.buffer.asUint8List();

      // Get temporary directory to save the image
      final tempDir = await getTemporaryDirectory();
      final file = File('${tempDir.path}/qr-code.png');

      // Write the bytes to the file
      await file.writeAsBytes(bytes);

      // Share the image
      await Share.shareXFiles([XFile(file.path)], text: 'Scan this QR code!');
    } catch (e) {
      // Toast.error(AppLocalizations.of(context)!.errorSharingQR);
    }
  }

  // Function to download the QR code to gallery (as you already have this functionality)
  Future<void> _downloadQR() async {
    if (context.mounted) {
      final result = await ImageGallerySaver.saveImage(
        await bufferFromRepaintBoundary(
            _qrKey.currentContext!.findRenderObject() as RenderRepaintBoundary),
        name: AppLocalizations.of(context)!.tipappQRCode,
      );
      if (result != null && result['isSuccess']) {
        Toast.success(AppLocalizations.of(context)!.qrDownloadedSuccessfully);
      } else {
        Toast.error(AppLocalizations.of(context)!.errorDownloadingQR);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Container for the QR code with background and padding
        Container(
          padding: const EdgeInsets.symmetric(
            horizontal: 40,
            vertical: 33,
          ), // Add padding around the QR code
          decoration: BoxDecoration(
            // color: Colors.white, // Set the background color to white
            color: Colors.white,

            borderRadius: BorderRadius.circular(8), // Set the border radius
            border: Border.all(
              color: Colors.white, // Set the border color to white
              width: 2.0, // Adjust the border width as needed
            ),
          ),
          child: RepaintBoundary(
            key: _qrKey,
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius:
                    BorderRadius.circular(8), // Border radius for QR image
              ),
              child: QrImageView(
                data:
                    "${Secrets.webUrl}/tip-provider/tip/${context.read<AuthBloc>().state.currentUser!.keyCloakID}",
                version: QrVersions.auto,
                size: 280.0,
                embeddedImageStyle: const QrEmbeddedImageStyle(
                  size: Size(80, 90),
                ),
                // Customizing the data module style
                dataModuleStyle: QrDataModuleStyle(
                  color: Colors.red, // Change the color of the QR code dots
                  dataModuleShape:
                      QrDataModuleShape.square, // Change the shape to circles
                ),
                // Optionally customize the eye style
                eyeStyle: QrEyeStyle(
                  color: Colors.red, // Change the color of the QR code eye
                  eyeShape: QrEyeShape.square, // Change the shape of the eyes
                ),
                errorCorrectionLevel: QrErrorCorrectLevel.H,
              ),
            ),
          ),
        ),
        const SizedBox(height: 10),
        // Download and Share Buttons outside the container
        Row(
          mainAxisAlignment:
              MainAxisAlignment.end, // Center the buttons horizontally
          children: [
            CircleAvatar(
              radius: 23,
              backgroundColor: Colors.white,
              child: IconButton(
                icon: SvgPicture.asset("assets/images/svg/download.svg"),
                onPressed: _downloadQR,
                // padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
              ),
            ),
            const SizedBox(width: 16), // Add space between the buttons
            CircleAvatar(
              radius: 23,
              backgroundColor: Colors.white,
              child: IconButton(
                icon: SvgPicture.asset("assets/images/svg/share.svg"),
                onPressed: _shareQRCode,
                // padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
