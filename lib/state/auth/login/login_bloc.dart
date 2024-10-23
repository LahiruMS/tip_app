import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:tipapp/services/auth/auth.service.dart';
import 'package:tipapp/services/core/apple.service.dart';
import 'package:tipapp/services/core/cache.service.dart';
import 'package:tipapp/services/core/google.service.dart';
import 'package:tipapp/services/core/facebook.service.dart';
import 'package:tipapp/state/auth/auth_bloc.dart';

part 'login_event.dart';
part 'login_state.dart';

class LoginBloc extends Bloc<LoginEvent, LoginState> {
  LoginBloc() : super(LoginState()) {
    on<LoginSubmit>((event, emit) async {
      final authbloc = BlocProvider.of<AuthBloc>(event.context);
      emit(state.copyWith(loading: true, attemptedType: event.type));
      if (event.type == AuthType.EMAIL) {
        if (state.formKey!.currentState!.validate()) {
          final result = await AuthService.login(state.emailController.text, state.passwordController.text);
          if (result != null && event.context.mounted) {
            await CacheService.setAPIAccessToken(result.accessToken);
            authbloc.add(Authenticate(event.context, result.user));
            state.emailController.clear();
            state.passwordController.clear();
          }
        }
      } else {
        AuthCredential? credential;
        if (event.type == AuthType.APPLE) {
          credential = await AppleService.login();
        } else if (event.type == AuthType.GOOGLE) {
          credential = await GoogleService.login();
        } else if (event.type == AuthType.FACEBOOK) {
          credential = await FacebookService.login();
        }
        if (credential != null && event.context.mounted) {
          final userCredential = await FirebaseAuth.instance.signInWithCredential(credential);
          if (userCredential.user != null && event.context.mounted) {
            final result = await AuthService.initiateSocialLogin(userCredential.user!.email!);
            if (result != null && event.context.mounted) {
              await CacheService.setAPIAccessToken(result.accessToken);
              final user = await AuthService.getCurrentUser();
              if (user != null && event.context.mounted) {
                authbloc.add(Authenticate(event.context, user));
              }
            }
          }
        }
      }
      emit(state.copyWith(loading: false));
    });
    on<ToggleShowPassword>((event, emit) {
      emit(state.copyWith(showPassword: !state.showPassword));
    });
    on<Reset>((event, emit) {
      emit(LoginState());
    });
  }
}
