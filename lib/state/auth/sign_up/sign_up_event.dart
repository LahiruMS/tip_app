part of 'sign_up_bloc.dart';

class SignUpEvent {
  const SignUpEvent();
}

class StepOneFormSubmit extends SignUpEvent {
  final AuthType type;
  final BuildContext context;
  const StepOneFormSubmit(this.context, this.type);
}

class StepTwoFormSubmit extends SignUpEvent {
  final BuildContext context;
  const StepTwoFormSubmit(this.context);
}

class StepThreeFormSubmit extends SignUpEvent {
  final BuildContext context;
  const StepThreeFormSubmit(this.context);
}

class CompleteSignUp extends SignUpEvent {
  final BuildContext context;
  const CompleteSignUp(this.context);
}

class ToggleShowPassword extends SignUpEvent {}

class ToggleShowConfirmPassword extends SignUpEvent {}

class SetPhoneNumber extends SignUpEvent {
  final String phone;
  const SetPhoneNumber(this.phone);
}

class SetWhatsappNumber extends SignUpEvent {
  final String whatsapp;
  const SetWhatsappNumber(this.whatsapp);
}

class SetProfileImage extends SignUpEvent {
  final File image;
  const SetProfileImage(this.image);
}

class RemoveProfileImage extends SignUpEvent {}

class ToggleEditMode extends SignUpEvent {}

class ForceReload extends SignUpEvent {}

class Reset extends SignUpEvent {}
