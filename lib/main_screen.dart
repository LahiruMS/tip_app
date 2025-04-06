import 'package:flutter/material.dart';

import 'dart:io';

import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:flutter_phoenix/flutter_phoenix.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:local_auth/local_auth.dart';
import 'package:tipapp/config/firebase_options.dart';
import 'package:tipapp/config/secrets.dart';
import 'package:tipapp/config/themes/themes.dart';
import 'package:tipapp/constants/constants.dart';
import 'package:tipapp/routes/routes.dart';
import 'package:tipapp/screens/auth/role_selection/role_selection.dart';
import 'package:tipapp/services/auth/auth.service.dart';
import 'package:tipapp/services/core/firebase/fcm.service.dart';
import 'package:tipapp/state/auth/auth_bloc.dart';
import 'package:tipapp/state/global/global_bloc.dart';
import 'package:tipapp/state/main.dart';
import 'package:tipapp/utils/utils.dart';
import 'package:upgrader/upgrader.dart';

import 'screens/auth/login/login.dart';
import 'screens/home/home.dart';
import 'services/user/model/user.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  bool _isBiometricAvailable = false;
  final LocalAuthentication auth = LocalAuthentication();

  Future<void> _checkBiometricAvailability() async {
    bool canAuthenticate = await auth.canCheckBiometrics;
    bool isDeviceSupported = await auth.isDeviceSupported();
    setState(() {
      _isBiometricAvailable = canAuthenticate && isDeviceSupported;
    });
  }

  Future<bool> _authenticate() async {
    try {
      return await auth.authenticate(
        localizedReason: 'Please authenticate to access the app',
        options: const AuthenticationOptions(
          biometricOnly: true,
        ),
      );
    } on PlatformException catch (e) {
      print(e);
      return false;
    }
  }

  @override
  void initState() {
    super.initState();
    // context.read<AuthBloc>().add(GetUserRoleFromLS());

    // checkSessionValid();
    _checkBiometricAvailability();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocBuilder<AuthBloc, AuthState>(
        builder: (context, authState) {
          final authBloc = context.read<AuthBloc>();

          return UpgradeAlert(
            dialogStyle: Platform.isIOS
                ? UpgradeDialogStyle.cupertino
                : UpgradeDialogStyle.material,
            child: Stack(
              children: [
                FutureBuilder(
                    future: AuthService.isSessionValid(),
                    builder: (context, snapshot) {
                      print(
                          'connectionState/////////////${snapshot.connectionState}');

                      if (snapshot.connectionState == ConnectionState.waiting) {
                        return const Center(child: CircularProgressIndicator());
                      }
                      bool isSessionValid = snapshot.data ?? false;
                      if (isSessionValid) {
                        if (_isBiometricAvailable) {
                          return FutureBuilder(
                              future: _authenticate(),
                              builder: (context, authSnapshot) {
                                if (!authSnapshot.hasData) {
                                  return const Center(
                                      child: CircularProgressIndicator());
                                }

                                bool isAuthenticated =
                                    authSnapshot.data ?? false;
                                return isAuthenticated
                                    ? navigateRoleScreen(
                                        context, authState.activeRole!)
                                    : const Login();
                              });
                        } else {
                          return navigateRoleScreen(
                              context, authState.activeRole!);
                        }
                      } else {
                        return const Login();
                      }
                    }),
                Container(),
              ],
            ),
          );
        },
      ),
    );
  }
}



