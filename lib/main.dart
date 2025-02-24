import 'dart:io';

import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:flutter_phoenix/flutter_phoenix.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:tipapp/components/tips/tips.dart';
import 'package:tipapp/config/firebase_options.dart';
import 'package:tipapp/config/secrets.dart';
import 'package:tipapp/config/themes/themes.dart';
import 'package:tipapp/constants/constants.dart';
import 'package:tipapp/routes/routes.dart';
import 'package:tipapp/screens/auth/role_selection/role_selection.dart';
import 'package:tipapp/screens/auth/sign_up/sign_up.dart';
import 'package:tipapp/screens/tip_balance/tip_balance.dart';
import 'package:tipapp/services/auth/auth.service.dart';
import 'package:tipapp/services/core/firebase/fcm.service.dart';
import 'package:tipapp/services/user/model/user.dart';
import 'package:tipapp/state/auth/auth_bloc.dart';
import 'package:tipapp/state/global/global_bloc.dart';
import 'package:tipapp/state/main.dart';
import 'package:tipapp/test.dart';
import 'package:tipapp/utils/utils.dart';
import 'package:upgrader/upgrader.dart';

import 'components/tips/Tip_screen.dart';
import 'screens/auth/login/login.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // runApp(NewMyApp());
  if (Secrets.appEnv == AppEnv.local.name) {
    HttpOverrides.global = AppHttpOverrides();
    await dotenv.load(fileName: ".env");
  }
  Secrets.load();
  List<Future> futures = [];
  if (DefaultFirebaseOptions.currentPlatform != null && Firebase.apps.isEmpty) {
    futures.add(
        Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform)
            .then((result) {
      return FCMService.initialize();
    }));
  }
  futures.add(AuthService.getCurrentUser());
  final futureResults = await Future.wait(futures);
  SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarBrightness: Brightness.light));
  SystemChrome.setPreferredOrientations(
      [DeviceOrientation.portraitUp, DeviceOrientation.portraitDown]).then((_) {
    runApp(MyApp(
        authenticated: futureResults.last != null &&
            (futureResults.last as User).absolute()));
  });
}

class MyApp extends StatefulWidget {
  final bool authenticated;
  const MyApp({super.key, this.authenticated = true});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  bool isSessionValid = false;

  void checkSessionValid() async {
    bool valid = await AuthService.isSessionValid();
    setState(() {
      isSessionValid = valid;
    });
  }

  @override
  void initState() {
    super.initState();
    checkSessionValid();

    print('isSessionValid///////// 0$isSessionValid');
  }

  @override
  Widget build(BuildContext context) {
    return Phoenix(
      child: MultiBlocProvider(
        providers: rootBlocProviders,
        child: BlocBuilder<GlobalBloc, GlobalState>(
          builder: (context, globalState) {
            return BlocBuilder<AuthBloc, AuthState>(
              builder: (context, authState) {
                return MaterialApp(
                  builder: FToastBuilder(),
                  onGenerateTitle: (context) =>
                      AppLocalizations.of(context)!.title,
                  debugShowCheckedModeBanner: false,
                  theme: Themes.list[globalState.theme],
                  navigatorKey: GlobalKeys.navigatorKey,
                  navigatorObservers: [routeObserver],
                  localizationsDelegates:
                      AppLocalizations.localizationsDelegates,
                  supportedLocales: AppLocalizations.supportedLocales,
                  locale: Locale(globalState.locale),
                  onGenerateRoute: Routes.onGenerateRoute,
                  home: UpgradeAlert(
                    dialogStyle: Platform.isIOS
                        ? UpgradeDialogStyle.cupertino
                        : UpgradeDialogStyle.material,
                    // upgrader: Upgrader(

                    //     dialogStyle: Platform.isIOS
                    //         ? UpgradeDialogStyle.cupertino
                    //         : UpgradeDialogStyle.material),
                    child: Stack(
                      children: [
                        FutureBuilder(
                            future: AuthService.isSessionValid(),
                            builder: (context, snapshot) {
                              if (!snapshot.hasData) {
                                return const Center(
                                    child:
                                        CircularProgressIndicator()); // Show loader while checking session
                              }
                              bool isSessionValid = snapshot.data ?? false;
                              return isSessionValid
                                  ? RoleSelection()
                                  : const Login();
                            }),
                        Container(),
                      ],
                    ),
                  ),
                );
              },
            );
          },
        ),
      ),
    );
  }
}
