import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:tipapp/services/auth/auth.service.dart';
import 'package:tipapp/services/core/cache.service.dart';
import 'package:tipapp/state/auth/auth_bloc.dart';

part 'sign_up_event.dart';
part 'sign_up_state.dart';

class SignUpBloc extends Bloc<SignUpEvent, SignUpState> {
  SignUpBloc() : super(SignUpState()) {
    on<StepOneFormSubmit>((event, emit) async {
      final authbloc = BlocProvider.of<AuthBloc>(event.context);
      emit(state.copyWith(loading: true, attemptedType: event.type));
      if (event.type == AuthType.EMAIL) {
        if (state.step1FormKey!.currentState!.validate()) {
          final result = await AuthService.initiateSignUp(state.emailController.text, state.passwordController.text);
          if (result != null && event.context.mounted) {
            await CacheService.setAPIAccessToken(result.accessToken);
            authbloc.add(Authenticate(event.context, result.user, isSignUp: true));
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
              authbloc.add(Authenticate(event.context, user.inflate(userCredential.user!), isSignUp: true));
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
    on<SetProfileImage>((event, emit) async {
      emit(state.copyWith(profileImage: event.image));
    });
    on<RemoveProfileImage>((event, emit) {
      emit(state.copyWith(profileImage: null));
    });
    on<ForceReload>((event, emit) {
      emit(state.copyWith(forceReload: DateTime.now().millisecondsSinceEpoch));
    });
    on<Reset>((event, emit) {
      emit(SignUpState());
    });
  }
}
