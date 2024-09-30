import 'package:flutter/foundation.dart';

class CommonService {
  static final CommonService _instance = CommonService._internal();
  CommonService._internal();
  factory CommonService() {
    return _instance;
  }

  // Step 4: Public method to log errors
  void logMessage(String message) {
    if (kDebugMode) {
      print(message); // or use any logging service
    }
  }
}