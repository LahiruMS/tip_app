part of 'sign_up_bloc.dart';

class SignUpEvent {
  const SignUpEvent();
}

class FormSubmit extends SignUpEvent {
  final AuthType type;
  final BuildContext context;
  const FormSubmit(this.context, this.type);
}

class ToggleShowPassword extends SignUpEvent {}

class ToggleShowConfirmPassword extends SignUpEvent {}

class Reset extends SignUpEvent {}
