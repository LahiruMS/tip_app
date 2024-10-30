part of 'sign_up_bloc.dart';

class SignUpState extends Equatable {
  late final TextEditingController emailController;
  late final TextEditingController passwordController;
  late final TextEditingController confirmPasswordController;
  late final TextEditingController firstNameController;
  late final TextEditingController lastNameController;
  late final TextEditingController addressController;
  late final TextEditingController dobController;
  late final TextEditingController phoneController;
  late final TextEditingController whatsappController;
  late final TextEditingController countryController;
  late final TextEditingController cityController;
  late final TextEditingController bioController;
  late final TextEditingController bankNameController;
  late final TextEditingController accountNumberController;
  late final TextEditingController ibanController;
  final File? profileImage;
  final bool loading;
  final bool showPassword;
  final bool showConfirmPassword;
  final AuthType? attemptedType;
  final bool editMode;
  late int? forceReload;
  GlobalKey<FormState>? step1FormKey;
  GlobalKey<FormState>? step2FormKey;
  GlobalKey<FormState>? step3FormKey;
  GlobalKey<FormState>? confirmationFormKey;

  SignUpState({
    TextEditingController? emailController,
    TextEditingController? passwordController,
    TextEditingController? confirmPasswordController,
    TextEditingController? firstNameController,
    TextEditingController? lastNameController,
    TextEditingController? addressController,
    TextEditingController? dobController,
    TextEditingController? phoneController,
    TextEditingController? whatsappController,
    TextEditingController? countryController,
    TextEditingController? cityController,
    TextEditingController? bioController,
    TextEditingController? bankNameController,
    TextEditingController? accountNumberController,
    TextEditingController? ibanController,
    this.profileImage,
    this.showPassword = false,
    this.showConfirmPassword = false,
    this.loading = false,
    this.attemptedType,
    this.editMode = false,
    this.forceReload,
    GlobalKey<FormState>? step1FormKey,
    GlobalKey<FormState>? step2FormKey,
    GlobalKey<FormState>? step3FormKey,
    GlobalKey<FormState>? confirmationFormKey,
  }) {
    this.emailController = emailController ?? TextEditingController();
    this.passwordController = passwordController ?? TextEditingController();
    this.confirmPasswordController = confirmPasswordController ?? TextEditingController();
    this.firstNameController = firstNameController ?? TextEditingController();
    this.lastNameController = lastNameController ?? TextEditingController();
    this.addressController = addressController ?? TextEditingController();
    this.dobController = dobController ?? TextEditingController();
    this.phoneController = phoneController ?? TextEditingController();
    this.whatsappController = whatsappController ?? TextEditingController();
    this.countryController = countryController ?? TextEditingController();
    this.cityController = cityController ?? TextEditingController();
    this.bioController = bioController ?? TextEditingController();
    this.bankNameController = bankNameController ?? TextEditingController();
    this.accountNumberController = accountNumberController ?? TextEditingController();
    this.ibanController = ibanController ?? TextEditingController();
    this.step1FormKey = step1FormKey ?? GlobalKey<FormState>();
    this.step2FormKey = step2FormKey ?? GlobalKey<FormState>();
    this.step3FormKey = step3FormKey ?? GlobalKey<FormState>();
    this.confirmationFormKey = confirmationFormKey ?? GlobalKey<FormState>();
  }

  SignUpState copyWith({
    TextEditingController? emailController,
    TextEditingController? passwordController,
    TextEditingController? confirmPasswordController,
    TextEditingController? firstNameController,
    TextEditingController? lastNameController,
    TextEditingController? addressController,
    TextEditingController? dobController,
    TextEditingController? phoneController,
    TextEditingController? whatsappController,
    TextEditingController? countryController,
    TextEditingController? cityController,
    TextEditingController? bioController,
    TextEditingController? bankNameController,
    TextEditingController? accountNumberController,
    TextEditingController? ibanController,
    File? profileImage,
    bool? showPassword,
    bool? showConfirmPassword,
    bool? loading,
    AuthType? attemptedType,
    bool? editMode,
    int? forceReload,
    GlobalKey<FormState>? step1FormKey,
    GlobalKey<FormState>? step2FormKey,
    GlobalKey<FormState>? step3FormKey,
    GlobalKey<FormState>? confirmationFormKey,
  }) =>
      SignUpState(
        emailController: emailController ?? this.emailController,
        passwordController: passwordController ?? this.passwordController,
        confirmPasswordController: confirmPasswordController ?? this.confirmPasswordController,
        firstNameController: firstNameController ?? this.firstNameController,
        lastNameController: lastNameController ?? this.lastNameController,
        addressController: addressController ?? this.addressController,
        dobController: dobController ?? this.dobController,
        phoneController: phoneController ?? this.phoneController,
        whatsappController: whatsappController ?? this.whatsappController,
        countryController: countryController ?? this.countryController,
        cityController: cityController ?? this.cityController,
        bioController: bioController ?? this.bioController,
        bankNameController: bankNameController ?? this.bankNameController,
        accountNumberController: accountNumberController ?? this.accountNumberController,
        ibanController: ibanController ?? this.ibanController,
        profileImage: profileImage ?? this.profileImage,
        showPassword: showPassword ?? this.showPassword,
        showConfirmPassword: showConfirmPassword ?? this.showConfirmPassword,
        loading: loading ?? this.loading,
        attemptedType: attemptedType ?? this.attemptedType,
        editMode: editMode ?? this.editMode,
        forceReload: forceReload ?? this.forceReload,
        step1FormKey: step1FormKey ?? this.step1FormKey,
        step2FormKey: step2FormKey ?? this.step2FormKey,
        step3FormKey: step3FormKey ?? this.step3FormKey,
        confirmationFormKey: confirmationFormKey ?? this.confirmationFormKey,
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
        phoneController,
        whatsappController,
        countryController,
        cityController,
        bioController,
        bankNameController,
        accountNumberController,
        ibanController,
        profileImage,
        showPassword,
        showConfirmPassword,
        loading,
        attemptedType,
        editMode,
        forceReload,
      ];
}
