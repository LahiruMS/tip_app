import 'package:intl/intl.dart';
import 'package:tipapp/models/home/tipHistory/tip_history_tp_model.dart';

class NotificationsResponse {
  final Data? data;
  final String message;

  NotificationsResponse({required this.data, required this.message});

  factory NotificationsResponse.fromJson(Map<String, dynamic> json) {
    return NotificationsResponse(
      data: json['data'] != null && json['data'] is Map<String, dynamic>
          ? Data.fromJson(json['data'])
          : null,
      message: json['message'] ?? '',
    );
  }
}

class Data {
  final List<NotificationItem> items;
  final Meta meta;
  Data({required this.items, required this.meta});
  factory Data.fromJson(Map<String, dynamic> json) {
    return Data(
      items: json['items'] is List
          ? (json['items'] as List)
              .map((item) => item is Map<String, dynamic>
                  ? NotificationItem.fromJson(item)
                  : null)
              .where((item) => item != null)
              .cast<NotificationItem>()
              .toList()
          : [],
      meta: json['meta'] != null && json['meta'] is Map<String, dynamic>
          ? Meta.fromJson(json['meta'])
          : Meta.empty(), // Default value in case of error
    );
  }
}

class NotificationItem {
  final int notificationID;
  final String userID;
  final String? tipperID;
  final String title;
  final String message;
  final String? notificationDate;
  final bool isRead;
  final String tipperProfilePictureUrl;
  final String? richText;
  final String? userType;
  final String? notificationType;
  final DateTime? sentAt;
  final DateTime createdAt;

  NotificationItem({
    required this.notificationID,
    required this.userID,
    required this.tipperID,
    required this.title,
    required this.message,
    required this.isRead,
    required this.tipperProfilePictureUrl,
    this.notificationDate,
    this.richText,
    this.userType,
    this.notificationType,
    this.sentAt,
    required this.createdAt,
  });

  factory NotificationItem.fromJson(Map<String, dynamic> json) {
    String formattedDate = "";
    if (json['NotificationDate'] != null) {
      DateTime parsedDateTime = DateTime.parse(json['NotificationDate']);
      print(parsedDateTime);
      // Format the DateTime object into a specific string format (dd/MM/yyyy)
      formattedDate = DateFormat('dd/MM/yyyy').format(parsedDateTime);
    }

    return NotificationItem(
      notificationID:
          json['NotificationID'] as int, // Assuming this is always non-null
      userID: json['UserID'] as String, // Assuming this is always non-null
      tipperID: json['TipperID'] as String?, // Assuming this is always non-null
      title: json['Title'] as String, // Assuming this is always non-null
      message: json['Message'] as String, // Assuming this is always non-null
      isRead:
          json['IsRead'] as bool? ?? false, // Provide a default value if null
      tipperProfilePictureUrl: json['TipperProfilePictureUrl'] as String? ??
          '', // Default to empty string if null
      richText: json['RichText'] as String?, // Nullable
      userType: json['UserType'] as String?, // Nullable
      notificationType: json['NotificationType'] as String?, // Nullable
      sentAt: json['sentAt'] != null
          ? DateTime.parse(json['sentAt'] as String)
          : null, // Nullable
      notificationDate: formattedDate,
      createdAt: json['createdAt'] != null
          ? DateTime.parse(json['createdAt'] as String)
          : DateTime.now(), // Provide default value if null
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'NotificationID': notificationID,
      'UserID': userID,
      'TipperID': tipperID,
      'Title': title,
      'Message': message,
      'NotificationDate': notificationDate,
      'IsRead': isRead,
      'TipperProfilePictureUrl': tipperProfilePictureUrl,
      'RichText': richText,
      'UserType': userType,
      'NotificationType': notificationType,
      'sentAt': sentAt?.toIso8601String(),
      'createdAt': createdAt.toIso8601String(),
    };
  }
}
