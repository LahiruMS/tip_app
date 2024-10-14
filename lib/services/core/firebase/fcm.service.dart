// import 'dart:io';
// import 'package:firebase_messaging/firebase_messaging.dart';
// import 'package:flodash/flodash.dart';
// import 'package:flutter/foundation.dart';
// import 'package:flutter_local_notifications/flutter_local_notifications.dart';

// class FCMService {

//   @pragma('vm:entry-point')
//   static Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
//     if (kDebugMode) {
//       print("Handling a background message: ${message.notification?.title}");
//     }
//   }

//   static Future initialize() async {
//     final FirebaseMessaging messaging = FirebaseMessaging.instance;
//     final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin = FlutterLocalNotificationsPlugin();

//     const AndroidNotificationChannel channel = AndroidNotificationChannel(
//       'high_importance_channel',
//       'High Importance Notifications',
//       importance: Importance.max,
//     );
//     NotificationSettings settings = await messaging.requestPermission(sound: true);
//     if (settings.authorizationStatus == AuthorizationStatus.authorized) {
//       await flutterLocalNotificationsPlugin.initialize(
//         const InitializationSettings(
//           android: AndroidInitializationSettings("ic_launcher"),
//           iOS: DarwinInitializationSettings(),
//         ),
//       );
//       if (Platform.isIOS) {
//         if (isFalsy(await flutterLocalNotificationsPlugin.resolvePlatformSpecificImplementation<IOSFlutterLocalNotificationsPlugin>()?.requestPermissions(
//               alert: true,
//               badge: true,
//               sound: true,
//             ))) return;
//         await messaging.setForegroundNotificationPresentationOptions(alert: true, badge: true, sound: true);
//       } else if (Platform.isAndroid) {
//         if (isFalsy(await flutterLocalNotificationsPlugin.resolvePlatformSpecificImplementation<AndroidFlutterLocalNotificationsPlugin>()?.requestPermission())) return;
//         await flutterLocalNotificationsPlugin.resolvePlatformSpecificImplementation<AndroidFlutterLocalNotificationsPlugin>()?.createNotificationChannel(channel);
//       }
//       FirebaseMessaging.onMessage.listen((RemoteMessage message) async {
//         RemoteNotification? notification = message.notification;
//         AndroidNotification? android = message.notification?.android;
//         if (notification != null && notification.android != null) {
//           flutterLocalNotificationsPlugin.show(
//               notification.hashCode,
//               notification.title,
//               notification.body,
//               NotificationDetails(
//                 android: AndroidNotificationDetails(
//                   channel.id,
//                   channel.name,
//                   icon: android?.smallIcon,
//                   importance: Importance.max,
//                 ),
//               ));
//         }
//       });
//       FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);
//     }
//   }
// }
