import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:tipapp/utils/constants.dart';

class ToastNotification {
  static final FToast fToast = FToast();

  static bool initialized = false;

  // Show success message
  static void showSuccessToast(String message) {
    _showToast(message, isSuccess: true);
  }

  // Show error message
  static void showErrorToast(String message, {int? duration}) {
    _showToast(message, isSuccess: false, duration:duration);
  }

  // Private method to display toast
  static void _showToast(String message,
      {required bool isSuccess, int? duration}) {
    Widget toast = Container(
      padding: const EdgeInsets.symmetric(
          horizontal: 20.0, vertical: 15), // Increased vertical padding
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
    if (!initialized) {
      fToast.init(AppGlobal.navigatorKey.currentContext!);
      initialized = true;
    }
    if (isSuccess) {
      fToast.showToast(
        child: toast,
        gravity: ToastGravity.CENTER,
        toastDuration: Duration(seconds: duration ?? 3), // Success case with expiration
      );
    } else {
      fToast.showToast(
        child: toast,
        gravity: ToastGravity.CENTER, // Error toast doesn't expire automatically,
        toastDuration: Duration(seconds: duration ?? 315)
      );
    }
  }
}
