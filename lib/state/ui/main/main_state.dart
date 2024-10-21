part of 'main_bloc.dart';

class MainState extends Equatable {
  final bool? isLoggedIn;

  const MainState({this.isLoggedIn});

  MainState copyWith({bool? isLoggedIn}) => MainState(isLoggedIn: isLoggedIn ?? this.isLoggedIn);

  @override
  List get props => [isLoggedIn];
}
