import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:tipapp/services/auth/auth.service.dart';
import 'package:tipapp/services/core/apple.service.dart';
import 'package:tipapp/services/core/cache.service.dart';
import 'package:tipapp/services/core/facebook.service.dart';
import 'package:tipapp/services/core/google.service.dart';
import 'package:tipapp/state/auth/auth_bloc.dart';

part 'sign_up_event.dart';
part 'sign_up_state.dart';

class SignUpBloc extends Bloc<SignUpEvent, SignUpState> {
  SignUpBloc() : super(SignUpState()) {
    on<FormSubmit>((event, emit) async {
      final authbloc = BlocProvider.of<AuthBloc>(event.context);
      emit(state.copyWith(loading: true, attemptedType: event.type));
      if (event.type == AuthType.EMAIL) {
        if (state.formKey!.currentState!.validate()) {
          final result = await AuthService.initiateSignUp(state.emailController.text, state.passwordController.text);
          if (result != null && event.context.mounted) {
            await CacheService.setAPIAccessToken(result.accessToken);
            authbloc.add(Authenticate(event.context, result.user, isSignUp: true));
            add(Reset());
          }
        }
      } else {
        final userCredential = await AuthBloc.getSocialUserCredential(event.context, event.type);
        if (userCredential?.user != null && event.context.mounted) {
          final result = await AuthService.initiateSocialLogin(userCredential!.user!.email!);
          if (result != null && event.context.mounted) {
            await CacheService.setAPIAccessToken(result.accessToken);
            final user = await AuthService.getCurrentUser();
            if (user != null && event.context.mounted) {
              authbloc.add(Authenticate(event.context, user, isSignUp: true));
            }
          }
        }
      }
      emit(state.copyWith(loading: false));
    });
    on<ToggleShowPassword>((event, emit) {
      emit(state.copyWith(showPassword: !state.showPassword));
    });
    on<ToggleShowConfirmPassword>((event, emit) {
      emit(state.copyWith(showConfirmPassword: !state.showConfirmPassword));
    });
    on<Reset>((event, emit) {
      emit(SignUpState());
    });
  }
}
