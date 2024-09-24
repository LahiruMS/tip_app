// import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:tipapp/endpoints.dart';
import 'package:tipapp/services/access_token/access_token.dart';
import 'package:tipapp/viewModels/home/home_view_model.dart';
import 'package:tipapp/viewModels/login/forgot_password_view_model.dart';
import 'package:tipapp/viewModels/login/login_view_model.dart';
import 'package:tipapp/viewModels/myProfile/view_profile_view_model.dart';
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
  // await Firebase.initializeApp(); // Initialize Firebase
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => LoginViewModel()),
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
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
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
    if (kDebugMode) {
      print(url);
    }
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: LoginPage(),
    );
  }
}
