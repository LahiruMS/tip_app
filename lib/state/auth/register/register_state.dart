part of 'register_bloc.dart';

class RegisterState extends Equatable {
  final String? email;
  final String? password;
  final String? confirmPassword;
  final String? firstName;
  final String? lastName;
  final String? dateOfBirth;
  final String? gender;
  final String? country;
  final bool showPassword;
  final bool showConfirmPassword;

  const RegisterState({
    this.email,
    this.password,
    this.confirmPassword,
    this.showPassword = false,
    this.firstName,
    this.lastName,
    this.dateOfBirth,
    this.gender,
    this.country,
    this.showConfirmPassword = false,
  });

  RegisterState copyWith({
    bool? isLoggedIn,
    String? email,
    String? password,
    String? confirmPassword,
    bool? showPassword,
    bool? showConfirmPassword,
    String? firstName,
    String? lastName,
    String? dateOfBirth,
    String? gender,
    String? country,
  }) =>
      RegisterState(
        email: email ?? this.email,
        password: password ?? this.password,
        showPassword: showPassword ?? this.showPassword,
        confirmPassword: confirmPassword ?? this.confirmPassword,
        showConfirmPassword: showConfirmPassword ?? this.showConfirmPassword,
        firstName: firstName ?? this.firstName,
        lastName: lastName ?? this.lastName,
        gender: gender ?? this.gender,
        dateOfBirth: dateOfBirth ?? this.dateOfBirth,
        country: country ?? this.country,
      );

  @override
  List get props => [
        email,
        password,
        showPassword,
        confirmPassword,
        showConfirmPassword,
        firstName,
        lastName,
        dateOfBirth,
        gender,
        country,
      ];
}
