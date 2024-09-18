import 'package:flutter/material.dart';

class IconNavigationWidget extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const IconNavigationWidget({
    super.key,
    required this.icon,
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
          Icon(
            icon,
            size: 40,
            color: Colors.white, // Set the icon color to white
          ),
          const SizedBox(height: 8),
          Text(
            label,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: Colors.white, // Set the text color to white
            ),
          ),
        ],
      ),
    );
  }
}
