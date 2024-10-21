import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:tipapp/state/ui/global/global_bloc.dart';
import 'package:tipapp/state/ui/loader/loader_bloc.dart';
import 'package:tipapp/state/ui/profile/profile_bloc.dart' as profile;
import 'package:tipapp/state/ui/settings/setting_bloc.dart';

List<BlocProvider> rootBlocProviders = [
  BlocProvider(create: (context) {
    final bloc = GlobalBloc();
    PackageInfo.fromPlatform().then((PackageInfo packageInfo) => bloc.add(SetVersion(packageInfo.version)));
    return bloc;
  }),
  BlocProvider(create: (context) {
    final bloc = SettingBloc();
    bloc.add(LoadSettings());
    return bloc;
  }),
  BlocProvider(create: (context) => LoaderBloc()),
  BlocProvider(create: (context) => profile.ProfileBloc()),
];

void resetStates(BuildContext context) {
  context.read<profile.ProfileBloc>().add(profile.Reset());
}
