import 'package:tipapp/services/core/api.service.dart';
import 'package:tipapp/services/core/cache.service.dart';
import 'package:tipapp/services/notification/model/notification.dart';
import 'package:tipapp/types/server_data.dart';
import 'package:tipapp/utils/utils.dart';

export 'model/notification.dart';

class NotificationService {
  static Future registerDevice(String userId) async {
    final token = await CacheService.getFCMToken();
    if (token == null) {
      return;
    }
    final deviceInfo = await getDeviceInfo();
    await http.post("/device-info", payload: {
      'token': token,
      'deviceUniqueId': deviceInfo.deviceId,
      'deviceType': deviceInfo.deviceType,
      'UserID': userId,
    });
  }

  static Future<PaginatedResponse<NotificationItem>> getNotifications(int page, int limit) async {
    final response = await http.get("/notifications?page=$page&limit=$limit");
    if (response['data'] != null && response['data'] is Map<String, dynamic>) {
      return PaginatedResponse<NotificationItem>.fromJson(response['data'], NotificationItem.fromJson);
    }
    return PaginatedResponse<NotificationItem>(items: const []);
  }

  static Future<void> markAllAsRead() {
    return http.patch("/notifications/mark-all-read");
  }
}
