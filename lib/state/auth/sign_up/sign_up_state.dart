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
  final File? profileImage;
  final bool loading;
  final bool showPassword;
  final bool showConfirmPassword;
  final AuthType? attemptedType;
  late int? forceReload;
  GlobalKey<FormState>? step1FormKey;
  GlobalKey<FormState>? step2FormKey;
  GlobalKey<FormState>? step3FormKey;

  SignUpState({
    TextEditingController? emailController,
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
    this.profileImage,
    this.showPassword = false,
    this.showConfirmPassword = false,
    this.loading = false,
    this.attemptedType,
    this.forceReload,
    GlobalKey<FormState>? step1FormKey,
    GlobalKey<FormState>? step2FormKey,
    GlobalKey<FormState>? step3FormKey,
  }) {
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
    this.step1FormKey = step1FormKey ?? GlobalKey<FormState>();
    this.step2FormKey = step2FormKey ?? GlobalKey<FormState>();
    this.step3FormKey = step3FormKey ?? GlobalKey<FormState>();
  }

  SignUpState copyWith({
    TextEditingController? emailController,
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
    File? profileImage,
    bool? showPassword,
    bool? showConfirmPassword,
    bool? loading,
    AuthType? attemptedType,
    int? forceReload,
    GlobalKey<FormState>? step1FormKey,
    GlobalKey<FormState>? step2FormKey,
    GlobalKey<FormState>? step3FormKey,
  }) =>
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
        profileImage: profileImage ?? this.profileImage,
        showPassword: showPassword ?? this.showPassword,
        showConfirmPassword: showConfirmPassword ?? this.showConfirmPassword,
        loading: loading ?? this.loading,
        attemptedType: attemptedType ?? this.attemptedType,
        forceReload: forceReload ?? this.forceReload,
        step1FormKey: step1FormKey ?? this.step1FormKey,
        step2FormKey: step2FormKey ?? this.step2FormKey,
        step3FormKey: step3FormKey ?? this.step3FormKey,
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
        profileImage,
        showPassword,
        showConfirmPassword,
        loading,
        attemptedType,
        forceReload,
      ];
}
