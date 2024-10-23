part of 'login_bloc.dart';

class LoginEvent {
  const LoginEvent();
}

class LoginSubmit extends LoginEvent {
  final AuthType type;
  final BuildContext context;
  const LoginSubmit(this.context, this.type);
}

class ToggleShowPassword extends LoginEvent {}

class Reset extends LoginEvent {}
