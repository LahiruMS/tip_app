import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:qr_code_scanner/qr_code_scanner.dart';
import 'package:tipapp/routes/routes.dart';
import 'package:tipapp/state/qr/qr_bloc.dart';
import 'package:tipapp/state/tip/tip_bloc.dart' as tip_bloc;
import 'package:tipapp/utils/utils.dart';

class Scanner extends StatefulWidget {
  const Scanner({super.key});

  @override
  State<Scanner> createState() => _ScannerState();
}

class _ScannerState extends State<Scanner> {
  final GlobalKey _qrKey = GlobalKey();
  QRViewController? _controller;

  @override
  void dispose() {
    _controller?.dispose();
    context.read<tip_bloc.TipBloc>().add(tip_bloc.Reset());
    super.dispose();
  }

  void _onQRViewCreated(QRViewController controller) {
    _controller = controller;
    _controller!.scannedDataStream.listen((scanData) {
      String scannedKeycloakId = scanData.code ?? '';
      if (scannedKeycloakId.contains("http")) {
        scannedKeycloakId = scannedKeycloakId.split("/").last;
      }
      if (scannedKeycloakId.isNotEmpty) {
        _controller!.pauseCamera();
        context.read<QRBloc>().add(ToggleShowScanner());
        context.read<tip_bloc.TipBloc>().add(tip_bloc.SetScannedUserKeycloakId(scannedKeycloakId));
        Navigator.pushNamed(context, Routes.postQrScan);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<QRBloc, QRState>(
      builder: (context, state) {
        final size = screenWidth * 0.6;
        if (!state.showScanner) {
          return Icon(Icons.qr_code, size: size);
        }
        return SizedBox(
          height: size,
          width: size,
          child: QRView(
            key: _qrKey,
            onQRViewCreated: _onQRViewCreated,
            overlay: QrScannerOverlayShape(
              borderColor: Colors.red,
              borderRadius: 10,
              borderLength: 30,
              borderWidth: 10,
              cutOutSize: 300,
            ),
          ),
        );
      },
    );
  }
}
