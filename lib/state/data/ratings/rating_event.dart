part of 'rating_bloc.dart';

abstract class RatingEvent extends Equatable {
  const RatingEvent();

  @override
  List<Object?> get props => [];
}

class FetchRatingSummary extends RatingEvent with DataFetchEvent {
  BuildContext context;
  FetchRatingSummary(this.context, {bool? useLoader, bool? useCache}) {
    this.useLoader = useLoader ?? true;
    this.useCache = useCache ?? false;
  }
}

class ForceReload extends RatingEvent {}
