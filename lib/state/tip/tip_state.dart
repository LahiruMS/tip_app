part of 'tip_bloc.dart';

class TipState extends Equatable {
  final String? scannedUserKeycloakId;
  final bool loading;
  final int? forceReload;

  const TipState({this.scannedUserKeycloakId, this.loading = false, this.forceReload});

  TipState copyWith({String? scannedUserKeycloakId, bool? loading, int? forceReload}) => TipState(
        scannedUserKeycloakId: scannedUserKeycloakId ?? this.scannedUserKeycloakId,
        loading: loading ?? this.loading,
        forceReload: forceReload ?? this.forceReload,
      );

  @override
  List get props => [scannedUserKeycloakId, loading, forceReload];
}
