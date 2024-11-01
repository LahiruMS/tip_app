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

class SetRating extends TipEvent {
  final double rating;
  const SetRating(this.rating);
}

class SetTipAmount extends TipEvent {
  final double tipAmount;
  const SetTipAmount(this.tipAmount);
}

class OnPlusTipAmount extends TipEvent {}

class OnMinusTipAmount extends TipEvent {}

class OnSubmit extends TipEvent {
  final BuildContext context;
  const OnSubmit(this.context);
}

class FetchServiceProviderTips extends TipEvent {
  final int? page;
  const FetchServiceProviderTips({this.page});
}

class FetchTipperTips extends TipEvent {
  final int? page;
  const FetchTipperTips({this.page});
}

class ResetTipInputs extends TipEvent {}

class InitializeListeners extends TipEvent {}

class ForceReload extends TipEvent {}

class Reset extends TipEvent {}
