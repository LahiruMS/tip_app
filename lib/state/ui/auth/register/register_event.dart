part of 'register_bloc.dart';

class RegisterEvent {
  const RegisterEvent();
}

class RegisterSubmit extends RegisterEvent {}

class ToggleShowPassword extends RegisterEvent {}

class ToggleShowConfirmPassword extends RegisterEvent {}

class SetEmail extends RegisterEvent {
  final String email;
  const SetEmail(this.email);
}

class SetPassword extends RegisterEvent {
  final String password;
  const SetPassword(this.password);
}

class SetConfirmPassword extends RegisterEvent {
  final String confirmPassword;
  const SetConfirmPassword(this.confirmPassword);
}

class SetFirstName extends RegisterEvent {
  final String firstName;
  const SetFirstName(this.firstName);
}

class SetLastName extends RegisterEvent {
  final String lastName;
  const SetLastName(this.lastName);
}

class SetDateOfBirth extends RegisterEvent {
  final String dateOfBirth;
  const SetDateOfBirth(this.dateOfBirth);
}

class SetGender extends RegisterEvent {
  final String gender;
  const SetGender(this.gender);
}

class SetCountry extends RegisterEvent {
  final String country;
  const SetCountry(this.country);
}

class Reset extends RegisterEvent {}