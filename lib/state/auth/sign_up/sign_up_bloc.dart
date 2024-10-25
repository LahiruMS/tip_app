import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:tipapp/state/auth/auth_bloc.dart';

part 'sign_up_event.dart';
part 'sign_up_state.dart';

class SignUpBloc extends Bloc<SignUpEvent, SignUpState> {
  SignUpBloc() : super(SignUpState()) {
    on<FormSubmit>((event, emit) {
      emit(state.copyWith(loading: true));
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
