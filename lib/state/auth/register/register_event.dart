part of 'register_bloc.dart';

class RegisterEvent {
  const RegisterEvent();
}

class RegisterSubmit extends RegisterEvent {}

class ToggleShowPassword extends RegisterEvent {}

class ToggleShowConfirmPassword extends RegisterEvent {}

class Reset extends RegisterEvent {}