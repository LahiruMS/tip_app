part of 'sign_up_bloc.dart';

class SignUpEvent {
  const SignUpEvent();
}

class StepOneFormSubmit extends SignUpEvent {
  final AuthType type;
  final BuildContext context;
  const StepOneFormSubmit(this.context, this.type);
}

class ToggleShowPassword extends SignUpEvent {}

class ToggleShowConfirmPassword extends SignUpEvent {}

class SetProfileImage extends SignUpEvent {
  final File image;
  const SetProfileImage(this.image);
}

class RemoveProfileImage extends SignUpEvent {}

class ForceReload extends SignUpEvent {}

class Reset extends SignUpEvent {}
