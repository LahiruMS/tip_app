import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:tipapp/types/types.dart';

part 'review_event.dart';
part 'review_state.dart';

class ReviewBloc extends Bloc<ReviewEvent, ReviewState> {
  ReviewBloc() : super(ReviewState()) {
    on<FetchRadioChannels>((event, emit) async {
      if (!event.context.mounted) return;
      // final programBloc =  event.context.read<ProgramBloc>();
      // emit(state.copyWith(radioChannels: state.radioChannels.copyWith(loading: event.useLoader)));
      // List<Channel> channels = await ChannelService.getChannels(useCache: event.useCache);
      // channels = state.channelOrder!.map((channelName) => channels.firstWhere((channel) => channel.name == channelName)).toList();
      // emit(state.copyWith(radioChannels: DataList(channels, loading: false, initialFetchComplete: true)));
      // if (state.selectedChannel == null) {
      //   add(SetSelectedChannel(channels.first));
      // }
      // for (final channel in channels) {
      //   programBloc.add(FetchRadioLineUp(channel: channel.id));
      // }
    });
    on<SetSelectedChannel>((event, emit) async {
      emit(state.copyWith(selectedChannel: event.channel));
    });
    on<ForceReload>((event, emit) async {
      emit(state.copyWith(forceReload: DateTime.now().millisecondsSinceEpoch));
    });
  }
}
