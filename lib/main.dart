// import 'package:firebase_core/firebase_core.dart';
import 'dart:io';

import 'package:device_info/device_info.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:overlay_support/overlay_support.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:tipapp/endpoints.dart';
import 'package:tipapp/services/access_token/access_token.dart';
import 'package:tipapp/services/notifications/notificationService.dart';
import 'package:tipapp/utils/constants.dart';
import 'package:tipapp/viewModels/home/home_view_model.dart';
import 'package:tipapp/viewModels/login/forgot_password_view_model.dart';
import 'package:tipapp/viewModels/login/login_view_model.dart';
import 'package:tipapp/viewModels/myProfile/view_profile_view_model.dart';
import 'package:tipapp/viewModels/notifications/notificationViewModel.dart';
import 'package:tipapp/viewModels/qr/qr_view_model.dart';
import 'package:tipapp/viewModels/register/register_view_model.dart';
import 'package:tipapp/viewModels/review/review_rating_summary_view_model.dart';
import 'package:tipapp/viewModels/review/review_view_model.dart';
import 'package:tipapp/viewModels/tipHistory/tip_history_view_model.dart';
import 'package:tipapp/viewModels/upload/url_upload_view_model.dart';
import 'package:tipapp/views/home/switchAccount/switch_up.dart';
import 'package:tipapp/views/login/login.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized(); // Ensure binding is initialized
  await Firebase.initializeApp(); // Initialize Firebase
  FirebaseMessaging.onBackgroundMessage(backgroundHandler);
  FirebaseMessaging messaging = FirebaseMessaging.instance;
  await FirebaseMessaging.instance.setAutoInitEnabled(true);
  // RemoteMessage? initialMessage =
  //     await FirebaseMessaging.instance.getInitialMessage();
  var prefs = await SharedPreferences.getInstance();
  NotificationSettings settings = await messaging.requestPermission(
    alert: true,
    announcement: false,
    badge: true,
    carPlay: false,
    criticalAlert: false,
    provisional: false,
    sound: true,
  );
  if (settings.authorizationStatus == AuthorizationStatus.authorized) {
    String? apnsToken = await FirebaseMessaging.instance.getAPNSToken();
    print('APNS Token: $apnsToken');
    final token = await FirebaseMessaging.instance.getToken();

    if (token != null) {
      if (kDebugMode) {
        print("FCM TOKEN:$token");
      }
      prefs.setString(FIREBASE_TOKEN, token);
    }
  } else {
    if (kDebugMode) {
      print('User declined or has not accepted permission');
    }
  }

  FirebaseMessaging.onMessage.listen((RemoteMessage message) {
    AppSnackBar appSnackBar = AppSnackBar();
    appSnackBar.show(
      title: message.notification?.title ?? "",
      description:
          message.notification?.body ?? "You received a new notification",
      durationInSecond: 2, // Customize the duration as needed
    );
  });
  FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {});
  messaging.onTokenRefresh.listen((newToken) {
    var token = prefs.getString(FIREBASE_TOKEN);
    if (newToken != token) {
      prefs.setString(FIREBASE_TOKEN, newToken);
    }
  });
  if (kDebugMode) {
    print('User granted permission: ${settings.authorizationStatus}');
  }
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => LoginViewModel()),
        ChangeNotifierProvider(create: (context) => NotificationViewModel()),
        ChangeNotifierProvider(create: (context) => RegisterViewModel()),
        ChangeNotifierProvider(create: (context) => ForgotPasswordViewModel()),
        ChangeNotifierProvider(
          create: (context) => HomeViewModel(TokenStorage()),
        ),
        ChangeNotifierProvider(create: (context) => ProfileViewModel()),
        ChangeNotifierProvider(
            create: (context) => QRServiceViewModel(TokenStorage())),
        ChangeNotifierProvider(create: (_) => TipViewModel()),
        ChangeNotifierProvider(create: (_) => TipReviewModel()),
        ChangeNotifierProvider(create: (_) => UploadViewModel()),
        ChangeNotifierProvider(create: (_) => RatingSummaryViewModel()),
        ChangeNotifierProvider(create: (_) => UserViewModel()),
        ChangeNotifierProvider(create: (context) => NotificationViewModel()),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  static GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      navigatorKey: AppGlobal.navigatorKey,
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: const Color(0xFFF8F7FF),
        colorScheme:
            ColorScheme.fromSeed(seedColor: const Color.fromARGB(255, 0, 0, 0)),
        useMaterial3: true,
        textTheme: GoogleFonts.poppinsTextTheme(
          Theme.of(context).textTheme,
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFFF8F7FF),
          foregroundColor: Colors.black,
        ),
      ),
      home: const MyHomePage(title: 'Flutter Demo Home Page'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  getData() {
    var url = Uri.parse(EndPoints.baseUrl);
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: LoginPage(),
    );
  }
}

Future<void> backgroundHandler(RemoteMessage message) async {
  if (kDebugMode) {
    print("Handling a background message: ${message.messageId}");
  }
}
