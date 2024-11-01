import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:tipapp/routes/routes.dart';
import 'package:tipapp/services/auth/auth.service.dart';

part 'password_reset_event.dart';
part 'password_reset_state.dart';

class PasswordResetBloc extends Bloc<PasswordResetEvent, PasswordResetState> {
  PasswordResetBloc() : super(PasswordResetState()) {
    on<FormSubmit>((event, emit) async {
      emit(state.copyWith(loading: true));
      if (state.formKey!.currentState!.validate()) {
        final result = await AuthService.forgotPassword(state.emailController.text);
        if (result != null && event.context.mounted) {
          Navigator.of(event.context).pushNamed(Routes.verification).then((result) {
            add(Reset());
          });
        }
      }
      emit(state.copyWith(loading: false));
    });
    on<SetFormKey>((event, emit) {
      emit(state.copyWith(formKey: event.key));
    });
    on<Reset>((event, emit) {
      emit(PasswordResetState());
    });
  }
}
