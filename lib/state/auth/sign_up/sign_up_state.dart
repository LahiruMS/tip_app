part of 'sign_up_bloc.dart';

class SignUpState extends Equatable {
  late final TextEditingController emailController;
  late final TextEditingController passwordController;
  late final TextEditingController confirmPasswordController;
  late final TextEditingController firstNameController;
  late final TextEditingController lastNameController;
  late final TextEditingController addressController;
  late final TextEditingController dobController;
  late final TextEditingController countryController;
  late final TextEditingController cityController;
  late final TextEditingController bankNameController;
  late final TextEditingController accountNumberController;
  late final TextEditingController ibanController;
  final bool loading;
  final bool showPassword;
  final bool showConfirmPassword;
  final AuthType? attemptedType;
  GlobalKey<FormState>? formKey;

  SignUpState(
      {TextEditingController? emailController,
      TextEditingController? passwordController,
      TextEditingController? confirmPasswordController,
      TextEditingController? firstNameController,
      TextEditingController? lastNameController,
      TextEditingController? addressController,
      TextEditingController? dobController,
      TextEditingController? countryController,
      TextEditingController? cityController,
      TextEditingController? bankNameController,
      TextEditingController? accountNumberController,
      TextEditingController? ibanController,
      this.showPassword = false,
      this.showConfirmPassword = false,
      this.loading = false,
      this.attemptedType,
      GlobalKey<FormState>? formKey}) {
    this.emailController = emailController ?? TextEditingController();
    this.passwordController = passwordController ?? TextEditingController();
    this.confirmPasswordController = confirmPasswordController ?? TextEditingController();
    this.firstNameController = firstNameController ?? TextEditingController();
    this.lastNameController = lastNameController ?? TextEditingController();
    this.addressController = addressController ?? TextEditingController();
    this.dobController = dobController ?? TextEditingController();
    this.countryController = countryController ?? TextEditingController();
    this.cityController = cityController ?? TextEditingController();
    this.bankNameController = bankNameController ?? TextEditingController();
    this.accountNumberController = accountNumberController ?? TextEditingController();
    this.ibanController = ibanController ?? TextEditingController();
    this.formKey = formKey ?? GlobalKey<FormState>();
  }

  SignUpState copyWith(
          {TextEditingController? emailController,
          TextEditingController? passwordController,
          TextEditingController? confirmPasswordController,
          TextEditingController? firstNameController,
          TextEditingController? lastNameController,
          TextEditingController? addressController,
          TextEditingController? dobController,
          TextEditingController? countryController,
          TextEditingController? cityController,
          TextEditingController? bankNameController,
          TextEditingController? accountNumberController,
          TextEditingController? ibanController,
          bool? showPassword,
          bool? showConfirmPassword,
          bool? loading,
          AuthType? attemptedType,
          GlobalKey<FormState>? formKey}) =>
      SignUpState(
        emailController: emailController ?? this.emailController,
        passwordController: passwordController ?? this.passwordController,
        confirmPasswordController: confirmPasswordController ?? this.confirmPasswordController,
        firstNameController: firstNameController ?? this.firstNameController,
        lastNameController: lastNameController ?? this.lastNameController,
        addressController: addressController ?? this.addressController,
        dobController: dobController ?? this.dobController,
        countryController: countryController ?? this.countryController,
        cityController: cityController ?? this.cityController,
        bankNameController: bankNameController ?? this.bankNameController,
        accountNumberController: accountNumberController ?? this.accountNumberController,
        ibanController: ibanController ?? this.ibanController,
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
        addressController,
        dobController,
        countryController,
        cityController,
        bankNameController,
        accountNumberController,
        ibanController,
        showPassword,
        showConfirmPassword,
        loading,
        attemptedType,
      ];
}
