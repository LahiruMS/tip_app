import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class IconNavigationWidget extends StatelessWidget {
  final String svgPath;
  final String label;
  final VoidCallback onTap;

  const IconNavigationWidget({
    super.key,
    required this.svgPath,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const SizedBox(height: 12),
          SvgPicture.asset(
            svgPath,
            width: 40,
            height: 40,
            color: Colors.white,
          ),
          const SizedBox(height: 8),
          Text(
            label,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: Colors.white, fontSize: 13, // Set the text color to white
            ),
          ),
        ],
      ),
    );
  }
}
