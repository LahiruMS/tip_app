import 'package:flutter/material.dart';

class DialogButton extends StatelessWidget {
  final BuildContext context;
  final String label;
  final Color backgroundColor;
  final Color textColor;
  final VoidCallback onPressed;
  final bool isOutline;

  const DialogButton({
    required this.context,
    required this.label,
    required this.backgroundColor,
    required this.textColor,
    required this.onPressed,
    this.isOutline = false,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: backgroundColor,
        foregroundColor: textColor,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        side: isOutline
            ? const BorderSide(color: Colors.black, width: 1)
            : BorderSide.none,
        minimumSize: const Size(double.infinity, 48),
      ),
      onPressed: onPressed,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 16),
        child: Text(
          label,
          style: TextStyle(fontSize: 16, color: textColor),
        ),
      ),
    );
  }
}
