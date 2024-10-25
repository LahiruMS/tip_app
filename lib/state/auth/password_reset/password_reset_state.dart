part of 'password_reset_bloc.dart';

class PasswordResetState extends Equatable {
  late final TextEditingController emailController;
  final bool loading;
  GlobalKey<FormState>? formKey;

  PasswordResetState({
    TextEditingController? emailController,
    this.loading = false,
    GlobalKey<FormState>? formKey,
  }) {
    this.emailController = emailController ?? TextEditingController();
    this.formKey = formKey ?? GlobalKey<FormState>();
  }

  PasswordResetState copyWith({TextEditingController? emailController, bool? loading, GlobalKey<FormState>? formKey}) => PasswordResetState(
        emailController: emailController ?? this.emailController,
        loading: loading ?? this.loading,
        formKey: formKey ?? this.formKey,
      );

  @override
  List get props => [emailController, loading];
}
