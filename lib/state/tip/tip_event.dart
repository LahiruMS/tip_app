part of 'tip_bloc.dart';

abstract class TipEvent extends Equatable {
  const TipEvent();

  @override
  List<Object?> get props => [];
}

class SetScannedUserKeycloakId extends TipEvent {
  final String keycloakId;
  const SetScannedUserKeycloakId(this.keycloakId);
}

class ForceReload extends TipEvent {}

class Reset extends TipEvent {}
