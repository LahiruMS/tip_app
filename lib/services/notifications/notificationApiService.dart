import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:tipapp/endpoints.dart';
import 'package:tipapp/models/notifications/notificationsResponse.dart';
import 'package:tipapp/services/access_token/access_token.dart';
import 'package:tipapp/utils/common.dart';

class NotificationApiService {
  final String _baseUrl = EndPoints.baseUrl;
  final TokenStorage _tokenStorage = TokenStorage();
  //Register Firebase Token
  Future registerToken(String fcmToken, String deviceToken, String deviceType,
      String userId) async {
    final String? accessToken = await _tokenStorage.getToken();
    final String url = '$_baseUrl/api/device-info';
    print(accessToken);
    print(userId);
    print(deviceToken);
    print(deviceType);
    try {
      final response = await http.post(
        Uri.parse(url),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $accessToken',
        },
        body: jsonEncode({
          'token': fcmToken,
          'deviceUniqueId': deviceToken,
          'deviceType': deviceType,
          'UserID': userId
        }),
      );
      if (response.statusCode == 201) {
        CommonService().logMessage("success registering token");
      } else if (response.statusCode != 201) {
        final Map<String, dynamic> errorData = jsonDecode(response.body);
        final String errorMessage = errorData['message'];
        throw Exception(errorMessage);
      } else {
        CommonService().logMessage(
            'Register token failed with status code: ${response.statusCode}');
      }
    } catch (e) {
      CommonService()
          .logMessage('An error occurred during registering token: $e');
      throw Exception(e.toString());
    }
  }

  Future<NotificationsResponse> getNotifications(int page) async {
    final String? accessToken = await _tokenStorage.getToken();
    final String url = '$_baseUrl/api/notifications?page=$page';
    try {
      final response = await http.get(
        Uri.parse(url),
        headers: {
          'Authorization': 'Bearer $accessToken',
          'Content-Type': 'application/json'
        },
      );
      if (response.statusCode == 200) {
        CommonService().logMessage("success get notifications");
        if (response.statusCode == 200) {
          final Map<String, dynamic> jsonResponse = jsonDecode(response.body);
          return NotificationsResponse.fromJson(jsonResponse);
        } else {
          throw Exception('Failed to load tips');
        }
      } else {
        CommonService().logMessage(
            'Get notifications failed with status code: ${response.statusCode}');
        throw Exception('Failed to load notifications');
      }
    } catch (e) {
      CommonService()
          .logMessage('An error occurred during getting notifications: $e');
      throw Exception(e.toString());
    }
  }

  Future<void> markAllNotificationsAsRead() async {
    final String? accessToken = await _tokenStorage.getToken();
    final String url = '$_baseUrl/api/notifications/mark-all-read';

    try {
      final response = await http.patch(
        Uri.parse(url),
        headers: {
          'Authorization': 'Bearer $accessToken',
          'Content-Type': 'application/json'
        },
      );

      if (response.statusCode == 200) {
        CommonService()
            .logMessage("Successfully marked all notifications as read");
      } else {
        CommonService().logMessage(
            'Mark all notifications as read failed with status code: ${response.statusCode}');
        throw Exception('Failed to mark notifications as read');
      }
    } catch (e) {
      CommonService().logMessage(
          'An error occurred while marking notifications as read: $e');
      throw Exception(e.toString());
    }
  }
}
