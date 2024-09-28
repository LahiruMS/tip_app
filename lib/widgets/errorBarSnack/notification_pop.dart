import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';

class ToastNotification {
  static final FToast fToast = FToast();

  // Show success message
  static void showSuccessToast(BuildContext context, String message) {
    _showToast(context, message, isSuccess: true);
  }

  // Show error message
  static void showErrorToast(BuildContext context, String message) {
    _showToast(context, message, isSuccess: false);
  }

  // Private method to display toast
  static void _showToast(BuildContext context, String message,
      {required bool isSuccess}) {
    fToast.init(context);

    Widget toast = Container(
      padding: const EdgeInsets.symmetric(
          horizontal: 20.0), // Increased vertical padding
      constraints: const BoxConstraints(
        minHeight: 60.0, // Set minimum height
      ),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10.0),
        color: const Color.fromARGB(255, 255, 255, 255),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.2), // Shadow color with opacity
            spreadRadius: 2, // How much the shadow will spread
            blurRadius: 6, // The blur radius of the shadow
            offset: const Offset(0, 3), // Offset in the x and y directions
          ),
        ],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            isSuccess ? Icons.check_circle : Icons.error,
            color: isSuccess
                ? const Color.fromARGB(255, 14, 216, 122)
                : const Color.fromARGB(255, 212, 0, 0),
          ),
          const SizedBox(width: 12.0),
          Expanded(
            child: Text(
              message,
              style: const TextStyle(
                color: Color.fromARGB(255, 0, 0, 0),
                fontSize: 16.0,
              ),
            ),
          ),
          IconButton(
            icon: const Icon(Icons.close),
            color: const Color.fromARGB(255, 0, 0, 0),
            onPressed: () {
              fToast.removeCustomToast();
            },
          ),
        ],
      ),
    );

      // Conditionally provide toastDuration if isSuccess is true
    if (isSuccess) {
      fToast.showToast(
        child: toast,
        gravity: ToastGravity.CENTER,
        toastDuration: const Duration(seconds: 2), // Success case with expiration
      );
    } else {
      fToast.showToast(
        child: toast,
        gravity: ToastGravity.CENTER, // Error toast doesn't expire automatically
      );
    }
  }
}
