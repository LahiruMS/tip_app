import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:flutter_phoenix/flutter_phoenix.dart';
import 'package:tipapp/constants/keys.dart';
import 'package:tipapp/constants/system.dart';
import 'package:tipapp/screens/auth/login/login.dart';
import 'package:tipapp/services/auth/auth.service.dart';
import 'package:tipapp/services/core/firebase/fcm.service.dart';
import 'package:upgrader/upgrader.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:tipapp/config/firebase_options.dart';
import 'package:tipapp/config/secrets.dart';
import 'package:tipapp/config/themes/themes.dart';
import 'package:tipapp/routes/routes.dart';
import 'package:tipapp/state/main.dart';
import 'package:tipapp/state/ui/global/global_bloc.dart';
import 'package:tipapp/state/ui/main/main_bloc.dart';
import 'package:tipapp/utils/utils.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  if (Secrets.appEnv == AppEnv.local.name) {
    HttpOverrides.global = AppHttpOverrides();
    await dotenv.load(fileName: ".env");
  }
  Secrets.load();
  List<Future> futures = [];
  if (DefaultFirebaseOptions.currentPlatform != null && Firebase.apps.isEmpty) {
    futures.add(Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform).then((result) {
      return FCMService.initialize();
    }));
  }
  futures.add(AuthService.getCurrentUser());
  final futureResults = await Future.wait(futures);
  SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(statusBarColor: Colors.transparent, statusBarBrightness: Brightness.dark));
  SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp, DeviceOrientation.portraitDown]).then((_) {
    runApp(MyApp(authenticated: futureResults.last != null));
  });
}

class MyApp extends StatefulWidget {
  final bool authenticated;
  const MyApp({super.key, this.authenticated = true});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  Widget build(BuildContext context) {
    return Phoenix(
      child: MultiBlocProvider(
        providers: rootBlocProviders,
        child: BlocBuilder<GlobalBloc, GlobalState>(
          builder: (context, state) {
            return MaterialApp(
              title: AppLocalizations.of(context)!.title,
              debugShowCheckedModeBanner: false,
              theme: Themes.list[state.theme],
              navigatorKey: GlobalKeys.navigatorKey,
              localizationsDelegates: AppLocalizations.localizationsDelegates,
              supportedLocales: AppLocalizations.supportedLocales,
              locale: Locale(state.locale),
              onGenerateRoute: Routes.onGenerateRoute,
              home: UpgradeAlert(
                  upgrader: Upgrader(dialogStyle: Platform.isIOS ? UpgradeDialogStyle.cupertino : UpgradeDialogStyle.material),
                  child: Stack(
                    children: [
                      BlocProvider(
                        create: (context) => MainBloc()..add(CheckLoginStatus(context: context)),
                        child: BlocBuilder<MainBloc, MainState>(
                          builder: (context, state) {
                            if (!widget.authenticated) {
                              return const Login();
                            }
                            return Container();
                          },
                        ),
                      ),
                      Container(),
                    ],
                  )),
            );
          },
        ),
      ),
    );
  }
}
