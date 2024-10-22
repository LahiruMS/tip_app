import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:tipapp/routes/routes.dart';
import 'package:tipapp/services/core/cache.service.dart';
import 'package:tipapp/services/notification/notification.service.dart';
import 'package:tipapp/services/user/model/user.dart';
import 'package:tipapp/state/main.dart';
import 'package:tipapp/utils/utils.dart';

part 'auth_event.dart';
part 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  AuthBloc() : super(const AuthState()) {
    on<Authenticate>((event, emit) {
      if (!event.context.mounted) return;
      CacheService.setAuthUser(event.user.toJson());
      NotificationService.registerDevice(event.user.keyCloakID);
      emit(state.copyWith(currentUser: event.user));
      if (event.user.role == UserRole.BOTH) {
        Navigator.pushReplacementNamed(event.context, Routes.dualRoleWelcome);
      } else {
        Navigator.pushReplacementNamed(event.context, Routes.home);
      }
    });
    on<SetCurrentUser>((event, emit) {
      emit(state.copyWith(currentUser: event.user));
    });
    on<Logout>((event, emit) {
      Cache.clear();
      resetStates(event.context);
      Navigator.pushReplacementNamed(event.context, Routes.login);
    });
    on<Reset>((event, emit) async {
      emit(const AuthState());
    });
  }
}
