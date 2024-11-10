import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_gallery_saver/image_gallery_saver.dart';
import 'package:qr_flutter/qr_flutter.dart';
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

  Future<void> _downloadQR() async {
    if (context.mounted) {
      final result = await ImageGallerySaver.saveImage(
        await bufferFromRepaintBoundary(_qrKey.currentContext!.findRenderObject() as RenderRepaintBoundary),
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
        RepaintBoundary(
          key: _qrKey,
          child: Container(
            decoration: BoxDecoration(
              color: Colors.white,
              border: Border.all(
                color: Colors.black, // Set the border color to black
                width: 2.0, // Adjust the border width as needed
              ),
            ),
            child: QrImageView(
              data: "${Secrets.webUrl}/tip-provider/tip/${context.read<AuthBloc>().state.currentUser!.keyCloakID}",
              version: QrVersions.auto,
              size: 225.0,
              embeddedImageStyle: const QrEmbeddedImageStyle(
                size: Size(80, 90),
              ),
              errorCorrectionLevel: QrErrorCorrectLevel.H,
            ),
          ),
        ),
        const SizedBox(height: 30),
        SizedBox(
          width: screenWidth * 0.6,
          child: RoundedTextButton(
            AppLocalizations.of(context)!.downloadQRCode,
            onPressed: _downloadQR,
            prefixIcon: Icons.download,
            color: Colors.white,
            textColor: Colors.black,
            outlineColor: Colors.grey[100],
            padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
          ),
        )
      ],
    );
  }
}
