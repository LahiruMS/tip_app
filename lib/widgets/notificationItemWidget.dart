// ignore_for_file: use_super_parameters

import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:tipapp/services/notification/notification.service.dart';

class NotificationWidget extends StatelessWidget {
  final NotificationItem? notification;
  final Function(NotificationItem) onTap;

  const NotificationWidget({
    Key? key,
    required this.notification,
    required this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => onTap(notification!),
      child: Column(
        children: [
          Padding(
            padding:
                const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Profile Picture
                CircleAvatar(
                  radius: 25,
                  backgroundColor: Colors.black,
                  child: ClipOval(
                    child: notification?.tipperProfilePictureUrl != null
                        ? Image.network(
                            notification!.tipperProfilePictureUrl,
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) {
                              // Display the placeholder/error image
                              return Image.asset('lib/utils/home/myprofile.png',
                                  fit: BoxFit.cover);
                            },
                          )
                        : Image.asset('lib/utils/home/myprofile.png',
                            fit: BoxFit
                                .cover), // Placeholder image when URL is null
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Padding(
                              padding: const EdgeInsets.only(left: 6),
                              child: Text(
                                notification?.title ?? "",
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16,
                                ),
                              )),
                          Text(
                            notification?.date?.toIso8601String() ?? "",
                            style: const TextStyle(
                              color: Colors.grey,
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                      Html(
                        data: notification?.message ?? "",
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // Divider after each notification item
          const Divider(
            height: 1, // Thickness of the divider
            color: Colors.grey, // Divider color
            indent: 16, // Optional: starting space from the left
            endIndent: 16, // Optional: ending space from the right
          ),
        ],
      ),
    );
  }
}
