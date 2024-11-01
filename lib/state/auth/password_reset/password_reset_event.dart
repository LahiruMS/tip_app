part of 'password_reset_bloc.dart';

class PasswordResetEvent {
  const PasswordResetEvent();
}

class FormSubmit extends PasswordResetEvent {
  final BuildContext context;
  const FormSubmit(this.context);
}

class SetFormKey extends PasswordResetEvent {
  final GlobalKey<FormState> key;
  const SetFormKey(this.key);
}

class Reset extends PasswordResetEvent {}
