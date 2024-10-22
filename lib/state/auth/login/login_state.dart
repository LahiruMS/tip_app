part of 'login_bloc.dart';

class LoginState extends Equatable {
  late final TextEditingController emailController;
  late final TextEditingController passwordController;
  final bool showPassword;
  final bool loading;
  late final GlobalKey<FormState>? formKey;

  LoginState({TextEditingController? emailController, TextEditingController? passwordController, this.showPassword = false, this.loading = false, GlobalKey<FormState>? formKey}) {
    this.emailController = emailController ?? TextEditingController();
    this.passwordController = passwordController ?? TextEditingController();
    this.formKey ??= formKey ?? GlobalKey<FormState>();
  }

  LoginState copyWith({TextEditingController? emailController, TextEditingController? passwordController, bool? showPassword, bool? loading, GlobalKey<FormState>? formKey}) =>
      LoginState(
        emailController: emailController ?? this.emailController,
        passwordController: passwordController ?? this.passwordController,
        showPassword: showPassword ?? this.showPassword,
        loading: loading ?? this.loading,
        formKey: formKey ?? this.formKey,
      );

  @override
  List get props => [emailController, passwordController, showPassword, loading];
}
