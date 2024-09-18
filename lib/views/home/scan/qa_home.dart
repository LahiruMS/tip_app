import 'package:flutter/material.dart';
import 'package:tipapp/views/home/scan/qr_code.dart';
import 'package:tipapp/views/home/scan/qr_service.dart';

class QRCodeCard extends StatelessWidget {
  final String role;

  const QRCodeCard({super.key, required this.role});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    // Conditional text based on role
    final String title = role == 'sp' ? 'Show QR Code' : 'Scan QR Code';
    final Widget targetPage =
        role == 'sp' ? const QRServicePage() : const QRPage();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Padding(
          padding: EdgeInsets.all(screenWidth * 0.05),
          child: Center(
            child: SizedBox(
              width: screenWidth * 0.9,
              child: Card(
                color: Colors.white,
                elevation: 2,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Padding(
                  padding: EdgeInsets.all(screenWidth * 0.01),
                  child: InkWell(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => targetPage),
                      );
                    },
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(Icons.qr_code,
                            size: 80, color: Colors.black),
                        SizedBox(width: screenWidth * 0.02),
                        if (title.isNotEmpty)
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                title,
                                style: const TextStyle(
                                  fontSize: 18,
                                  color: Colors.black,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
