import 'package:device_info/device_info.dart';
import 'dart:io';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:tipapp/services/notifications/notificationApiService.dart';
import 'package:tipapp/utils/constants.dart';

class FirebaseUtil {
  final NotificationApiService _notificationApiService =
      NotificationApiService();

  // Fetch device info based on the platform
  static Future<Map<dynamic, dynamic>> getDeviceInfo() async {
    DeviceInfoPlugin deviceInfo = DeviceInfoPlugin();

    var deviceMap = {};
    if (Platform.isAndroid) {
      AndroidDeviceInfo androidInfo = await deviceInfo.androidInfo;
      String uniqueId = androidInfo.androidId; // Unique device ID
      String deviceType = "Android"; // Device type
      deviceMap["deviceType"] = deviceType;
      deviceMap["deviceId"] = uniqueId;
    } else if (Platform.isIOS) {
      IosDeviceInfo iosInfo = await deviceInfo.iosInfo;
      String uniqueId = iosInfo.identifierForVendor; // Unique device ID
      String deviceType = "iOS"; // Device type
      deviceMap["deviceType"] = deviceType;
      deviceMap["deviceId"] = uniqueId;
    }
    return deviceMap;
  }

  // Register device to Firebase with user ID
  Future<void> registerDevice(String userId) async {
    var prefs = await SharedPreferences.getInstance();
    var token = prefs.getString(FIREBASE_TOKEN) ?? "";
    if (token.isNotEmpty) {
      final deviceDetails = await getDeviceInfo();
      await _notificationApiService.registerToken(
        token,
        deviceDetails["deviceId"],
        deviceDetails["deviceType"],
        userId,
      );
    }
  }
}
