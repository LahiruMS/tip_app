import 'package:flutter/material.dart';

class NoDataWidget extends StatelessWidget {
  final String message;
  final String imagePath;
  final double width;
  final double height;

  const NoDataWidget({
    Key? key,
    this.message = 'No data available',
    this.imagePath = 'lib/utils/home/nodata.png',
    this.width = 520.0, // Default width
    this.height = 220.0, // Default height
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Image.asset(
            imagePath,
            width: width,
            height: height,
          ),
          const SizedBox(height: 10),
          Text(
            message,
            style: const TextStyle(fontSize: 12, color: Colors.blueGrey),
          ),
        ],
      ),
    );
  }
}
