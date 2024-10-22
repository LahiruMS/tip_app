part of 'login_bloc.dart';

enum LoginType {
  EMAIL,
  GOOGLE,
  FACEBOOK,
  APPLE,
}

class LoginEvent {
  const LoginEvent();
}

class LoginSubmit extends LoginEvent {
  final LoginType type;
  final BuildContext context;
  const LoginSubmit(this.context, this.type);
}

class ToggleShowPassword extends LoginEvent {}

class Reset extends LoginEvent {}
