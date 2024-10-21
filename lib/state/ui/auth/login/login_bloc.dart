import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:tipapp/services/core/google.service.dart';
import 'package:tipapp/services/core/facebook.service.dart';

part 'login_event.dart';
part 'login_state.dart';

class LoginBloc extends Bloc<LoginEvent, LoginState> {
  LoginBloc() : super(const LoginState()) {
    on<LoginSubmit>((event, emit) async {
      switch(event.type) {
        case LoginType.email:
          emit(state.copyWith(isLoggedIn: true));
          break;
        case LoginType.google:
          await GoogleService.login();
          break;
        case LoginType.facebook:
          await FacebookService.login();
          break;
        case LoginType.apple:
          break;
      }
    });
    on<ToggleShowPassword>((event, emit) {
      emit(state.copyWith(showPassword: !state.showPassword));
    });
    on<SetEmail>((event, emit) {
      emit(state.copyWith(loginEmail: event.email));
    });
    on<SetPassword>((event, emit) {
      emit(state.copyWith(loginPassword: event.password));
    });
    on<Reset>((event, emit) {
      emit(const LoginState());
    });
  }
}
