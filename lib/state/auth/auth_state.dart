part of 'auth_bloc.dart';

enum AuthType {
  EMAIL,
  GOOGLE,
  FACEBOOK,
  APPLE,
}

class AuthState extends Equatable {
  final User? currentUser;
  final UserRole? activeRole;


  const AuthState({this.currentUser, this.activeRole});

  AuthState copyWith({User? currentUser, UserRole? activeRole}) => AuthState(
        currentUser: currentUser ?? this.currentUser,
        activeRole: activeRole ?? this.activeRole,
      );

  @override
  List get props => [currentUser, activeRole];

  get user => null;
}
