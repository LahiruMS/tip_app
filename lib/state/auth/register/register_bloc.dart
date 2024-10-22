import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';

part 'register_event.dart';
part 'register_state.dart';

class RegisterBloc extends Bloc<RegisterEvent, RegisterState> {
  RegisterBloc() : super(const RegisterState()) {
    on<RegisterSubmit>((event, emit) {
      emit(state.copyWith(isLoggedIn: true));
    });
    on<ToggleShowPassword>((event, emit) {
      emit(state.copyWith(showPassword: !state.showPassword));
    });
    on<ToggleShowConfirmPassword>((event, emit) {
      emit(state.copyWith(showConfirmPassword: !state.showConfirmPassword));
    });
    on<SetEmail>((event, emit) {
      emit(state.copyWith(email: event.email));
    });
    on<SetPassword>((event, emit) {
      emit(state.copyWith(password: event.password));
    });
    on<SetConfirmPassword>((event, emit) {
      emit(state.copyWith(confirmPassword: event.confirmPassword));
    });
    on<SetFirstName>((event, emit) {
      emit(state.copyWith(firstName: event.firstName));
    });
    on<SetLastName>((event, emit) {
      emit(state.copyWith(lastName: event.lastName));
    });
    on<SetDateOfBirth>((event, emit) {
      emit(state.copyWith(dateOfBirth: event.dateOfBirth));
    });
    on<SetGender>((event, emit) {
      emit(state.copyWith(gender: event.gender));
    });
    on<SetCountry>((event, emit) {
      emit(state.copyWith(country: event.country));
    });
    on<Reset>((event, emit) {
      emit(const RegisterState());
    });
  }
}
