import 'dart:async';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:qr_code_scanner/qr_code_scanner.dart';
import 'package:tipapp/viewModels/qr/qr_view_model.dart';
import 'package:tipapp/views/home/scan/afterScan/after_scan.dart';
import 'package:tipapp/widgets/errorBarSnack/notification_pop.dart';
import 'package:tipapp/widgets/log_with_text.dart';

class QRPage extends StatefulWidget {
  const QRPage({super.key});

  @override
  _QRPageState createState() => _QRPageState();
}

class _QRPageState extends State<QRPage> {
  final GlobalKey qrKey = GlobalKey(debugLabel: 'QR');
  QRViewController? controller;
  String qrText = '';
  bool showScanner = false;
  Timer? _scanTimer;

  @override
  void reassemble() {
    super.reassemble();
    if (Platform.isAndroid) {
      controller?.pauseCamera();
    }
    controller?.resumeCamera();
  }

  void _onQRViewCreated(QRViewController controller) {
    this.controller = controller;
    controller.scannedDataStream.listen((scanData) {
      setState(() {
        qrText = scanData.code!;
        showScanner = false; // Hide the scanner after scanning
      });

      // Navigate to AfterScanPage with the scanned data
      if (qrText.isNotEmpty) {
        controller.pauseCamera();
        _scanTimer?.cancel(); // Pause the camera after scanning
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => ScanAfterPage(qrData: qrText),
          ),
        );
      }

      _scanTimer = Timer(const Duration(seconds: 5), () {
        if (qrText.isEmpty) {
          _showToastAndNavigateHome();
        }
      });
    });
  }

  void _showToastAndNavigateHome() {
    ToastNotification.showErrorToast(
      context,
      'While scanning, an error occurred. Please try again.',
    );
    // Navigate to Home Screen
    Navigator.pop(context);
    // Adjust this route as needed
  }

  @override
  void dispose() {
    controller?.dispose();
    _scanTimer?.cancel();
    super.dispose();
  }

  void _toggleScanner() {
    // Navigator.push(
    //   context,
    //   MaterialPageRoute(builder: (context) => const PaymentAddPage()),
    // );
    final change = Provider.of<QRServiceViewModel>(context, listen: false);

    if (change.errorMessage != null) {
      final message = change.errorMessage;
      ToastNotification.showErrorToast(context, message!);
    } else {
      // Navigator.push(
      //   context,
      //   MaterialPageRoute(
      //       builder: (context) => const ScanAfterPage(
      //             qrData: '',
      //           )),
      // );
      setState(() {
        showScanner = !showScanner;
        if (showScanner) {
          _scanTimer?.cancel();
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final mediaQuery = MediaQuery.of(context);
    final screenWidth = mediaQuery.size.width;

    double spacingBetweenWidgets;
    double spacingBetweenWidgetsMap;
    double spacingBetweenWidgetsMapButton;
    if (screenWidth > 600) {
      spacingBetweenWidgets = 4;
      spacingBetweenWidgetsMap = 0.40;
      spacingBetweenWidgetsMapButton = 18;
    } else if (screenWidth > 500 && screenWidth <= 540) {
      spacingBetweenWidgets = 4;
      spacingBetweenWidgetsMap = 0.40;
      spacingBetweenWidgetsMapButton = 18;
    } else {
      spacingBetweenWidgets = 30;
      spacingBetweenWidgetsMap = 0.80;
      spacingBetweenWidgetsMapButton = 28;
    }

    return Scaffold(
      appBar: AppBar(
        forceMaterialTransparency: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.zero, // Ensure no additional padding
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const Center(
                child: LogoWithText(),
              ),
              SizedBox(
                width: screenWidth * spacingBetweenWidgetsMap,
                height: screenWidth * spacingBetweenWidgetsMap,
                child: showScanner
                    ? QRView(
                        key: qrKey,
                        onQRViewCreated: _onQRViewCreated,
                        overlay: QrScannerOverlayShape(
                          borderColor: Colors.red,
                          borderRadius: 10,
                          borderLength: 30,
                          borderWidth: 10,
                          cutOutSize: 300,
                        ),
                      )
                    : Image.asset(
                        'lib/utils/home/qr.png',
                        width: screenWidth * 0.80,
                        height: screenWidth * 0.80,
                      ),
              ),
              SizedBox(height: spacingBetweenWidgets), // Apply spacing
              SizedBox(
                width: screenWidth * 0.9,
                child: showScanner
                    ? ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color.fromARGB(255, 0, 0, 0),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        onPressed: () {
                          // Call to toggle the scanner
                          Navigator.pop(context);
                        },
                        child: Padding(
                          padding: EdgeInsets.symmetric(
                              vertical: spacingBetweenWidgetsMapButton),
                          child: const Text(
                            'Back to Home',
                            style: TextStyle(fontSize: 20, color: Colors.white),
                          ),
                        ),
                      )
                    : ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color.fromARGB(255, 0, 0, 0),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        onPressed: _toggleScanner,
                        child: Padding(
                          padding: EdgeInsets.symmetric(
                              vertical: spacingBetweenWidgetsMapButton),
                          child: const Text(
                            'Scan QR Code',
                            style: TextStyle(fontSize: 20, color: Colors.white),
                          ),
                        ),
                      ),
              ),
              const SizedBox(height: 10.0),
              const Text(
                'Found on your parcel',
                style: TextStyle(
                  fontSize: 20.0,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 10.0),
            ],
          ),
        ),
      ),
    );
  }
}
