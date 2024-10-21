part of 'main_bloc.dart';

class MainEvent extends Equatable {
  const MainEvent();

  @override
  List<Object?> get props => [];
}

class CheckLoginStatus extends MainEvent {
  final BuildContext context;

  const CheckLoginStatus({required this.context});

  @override
  List<Object?> get props => [context];
}
