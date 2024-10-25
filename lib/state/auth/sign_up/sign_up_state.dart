part of 'sign_up_bloc.dart';

class SignUpState extends Equatable {
  final TextEditingController? emailController;
  final TextEditingController? passwordController;
  final TextEditingController? confirmPasswordController;
  final TextEditingController? firstNameController;
  final TextEditingController? lastNameController;
  final TextEditingController? dobController;
  final TextEditingController? genderController;
  final TextEditingController? countryController;
  final bool loading;
  final bool showPassword;
  final bool showConfirmPassword;
  final AuthType? attemptedType;
  GlobalKey<FormState>? formKey;

  SignUpState({
    this.emailController,
    this.passwordController,
    this.confirmPasswordController,
    this.firstNameController,
    this.lastNameController,
    this.dobController,
    this.genderController,
    this.countryController,
    this.showPassword = false,
    this.showConfirmPassword = false,
    this.loading = false,
    this.attemptedType,
    GlobalKey<FormState>? formKey
  }) {
    this.formKey = formKey ?? GlobalKey<FormState>();
  }

  SignUpState copyWith({
    TextEditingController? emailController,
    TextEditingController? passwordController,
    TextEditingController? confirmPasswordController,
    TextEditingController? firstNameController,
    TextEditingController? lastNameController,
    TextEditingController? dobController,
    TextEditingController? genderController,
    TextEditingController? countryController,
    bool? showPassword,
    bool? showConfirmPassword,
    bool? loading,
    AuthType? attemptedType,
    GlobalKey<FormState>? formKey
  }) =>
      SignUpState(
        emailController: emailController ?? this.emailController,
        passwordController: passwordController ?? this.passwordController,
        confirmPasswordController: confirmPasswordController ?? this.confirmPasswordController,
        firstNameController: firstNameController ?? this.firstNameController,
        lastNameController: lastNameController ?? this.lastNameController,
        genderController: genderController ?? this.genderController,
        dobController: dobController ?? this.dobController,
        countryController: countryController ?? this.countryController,
        showPassword: showPassword ?? this.showPassword,
        showConfirmPassword: showConfirmPassword ?? this.showConfirmPassword,
        loading: loading ?? this.loading,
        attemptedType: attemptedType ?? this.attemptedType,
        formKey: formKey ?? this.formKey,
      );

  @override
  List get props => [
        emailController,
        passwordController,
        confirmPasswordController,
        firstNameController,
        lastNameController,
        dobController,
        genderController,
        countryController,
        showPassword,
        showConfirmPassword,
        loading,
        attemptedType,
      ];
}
