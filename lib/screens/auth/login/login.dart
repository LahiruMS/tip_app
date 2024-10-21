import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:tipapp/state/ui/auth/login/login_bloc.dart';

import 'mobile/mobile.dart';
import 'tablet/tablet.dart';

class Login extends StatelessWidget {
  const Login({super.key});

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion(
      value: const SystemUiOverlayStyle(statusBarColor: Colors.transparent, statusBarBrightness: Brightness.light),
      child: Scaffold(
        resizeToAvoidBottomInset: false,
        body: BlocProvider(
          create: (context) => LoginBloc(),
          child: MediaQuery.removePadding(
            context: context,
            removeTop: true,
            child: ResponsiveSizer(builder: (context, orientation, screenType) {
              return const Mobile(); // TODO: Change to the lines below to switch between mobile and tablet layouts
              // if (screenType == ScreenType.mobile) return const Mobile();
              // return const Tablet();
            }),
          ),
        ),
      ),
    );
  }
}
