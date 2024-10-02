import 'dart:typed_data';
import 'dart:ui' as ui;
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:provider/provider.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:tipapp/viewModels/qr/qr_view_model.dart';
import 'package:tipapp/views/home/review/review.dart';
import 'package:tipapp/views/home/review/review_with_reply.dart';
import 'package:tipapp/views/home/scan/tip_balance.dart';
import 'package:tipapp/widgets/errorBarSnack/notification_pop.dart';
import 'package:tipapp/widgets/log_with_text.dart';
import 'package:image_gallery_saver/image_gallery_saver.dart';

class QRServicePage extends StatefulWidget {
  const QRServicePage({super.key});

  @override
  _QRServicePageState createState() => _QRServicePageState();
}

class _QRServicePageState extends State<QRServicePage> {
  final GlobalKey _qrKey = GlobalKey();

  @override
  void initState() {
    super.initState();
    Provider.of<QRServiceViewModel>(context, listen: false).loadQRCodeData();
  }

  Future<void> _downloadQRCode() async {
    try {
      RenderRepaintBoundary boundary =
          _qrKey.currentContext!.findRenderObject() as RenderRepaintBoundary;
      ui.Image image = await boundary.toImage();
      ByteData? byteData =
          await image.toByteData(format: ui.ImageByteFormat.png);
      Uint8List buffer = byteData!.buffer.asUint8List();

      final result = await ImageGallerySaver.saveImage(buffer);
      if (result != null && result['isSuccess']) {
        ToastNotification.showSuccessToast(
             "QR downloaded successfully");
      } else {
        ToastNotification.showErrorToast( "Error downloading QR");
      }
    } catch (e) {
      if (kDebugMode) {
        print(e);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final mediaQuery = MediaQuery.of(context);
    final screenWidth = mediaQuery.size.width;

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
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const Center(
                child: LogoWithText(),
              ),
              const SizedBox(height: 20.0),
              const Center(
                child: Text(
                  'QR Code',
                  style: TextStyle(
                    fontSize: 18,
                    color: Color.fromARGB(255, 0, 0, 0),
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const SizedBox(height: 30.0),
              Consumer<QRServiceViewModel>(
                builder: (context, viewModel, child) {
                  if (viewModel.qrData == null) {
                    return const CircularProgressIndicator(
                      color: Colors.black,
                    ); // Show loading indicator
                  }
                  return RepaintBoundary(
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
                        data: viewModel.qrData!,
                        version: QrVersions.auto,
                        size: 250.0,
                        embeddedImageStyle: const QrEmbeddedImageStyle(
                          size: Size(80, 90),
                        ),
                        errorCorrectionLevel: QrErrorCorrectLevel.H,
                      ),
                    ),
                  );
                },
              ),
              const SizedBox(height: 20.0),
              Center(
                child: SizedBox(
                  width: screenWidth * 0.6,
                  child: ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                      padding: const EdgeInsets.symmetric(
                          vertical: 8, horizontal: 16),
                    ),
                    onPressed: () async {
                      await _downloadQRCode();
                    },
                    icon: const Icon(
                      Icons.download,
                      color: Color.fromARGB(255, 0, 0, 0),
                    ),
                    label: const Text(
                      'Download QR Code',
                      style: TextStyle(
                        fontSize: 16,
                        color: Color.fromARGB(255, 0, 0, 0),
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 40.0),
              Center(
                child: SizedBox(
                  width: screenWidth * 0.9,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color.fromARGB(255, 0, 0, 0),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    onPressed: () {
                      // Navigate to the Reviews page or handle this button's action
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) => const ReviewWithReplyPage()),
                      );
                    },
                    child: const Padding(
                      padding: EdgeInsets.symmetric(vertical: 16),
                      child: Text(
                        'Reviews',
                        style: TextStyle(
                          fontSize: 20,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 10.0),
              Center(
                child: SizedBox(
                  width: screenWidth * 0.9,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color.fromARGB(255, 0, 0, 0),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) => const TipBalancePage()),
                      );
                      // Navigate to the Tip Balance page or handle this button's action
                    },
                    child: const Padding(
                      padding: EdgeInsets.symmetric(vertical: 16),
                      child: Text(
                        'Tip Balance',
                        style: TextStyle(
                          fontSize: 20,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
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
