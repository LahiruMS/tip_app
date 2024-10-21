part of 'review_bloc.dart';

abstract class ReviewEvent extends Equatable {
  const ReviewEvent();

  @override
  List<Object?> get props => [];
}

class FetchRadioChannels extends ReviewEvent with DataFetchEvent {
  BuildContext context;
  FetchRadioChannels(this.context, {bool? useLoader, bool? useCache}) {
    this.useLoader = useLoader ?? true;
    this.useCache = useCache ?? false;
  }
}

class SetSelectedChannel extends ReviewEvent {
  final Channel channel;

  const SetSelectedChannel(this.channel);

  @override
  List<Object?> get props => [channel];
}

class ForceReload extends ReviewEvent {}
