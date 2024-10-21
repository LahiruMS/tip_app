part of 'review_bloc.dart';

class ReviewState extends Equatable {
  late final DataList<Channel> radioChannels;
  final Channel? selectedChannel;
  final int? forceReload;
  late final String? primaryChannel;
  late final List<String>? channelOrder;

  ReviewState({DataList<Channel>? radioChannels, this.selectedChannel, this.forceReload, String? primaryChannel, List<String>? channelOrder}) {
    this.radioChannels = radioChannels ?? DataList(const []);
    this.primaryChannel = primaryChannel ?? FlavorConfig.instance.name;
    this.channelOrder = channelOrder ?? FlavorConfig.instance.variables["channelOrder"];
  }

  ReviewState copyWith({DataList<Channel>? radioChannels, Channel? selectedChannel, int? forceReload, String? primaryChannel, List<String>? channelOrder}) => ReviewState(
      radioChannels: radioChannels ?? this.radioChannels,
      selectedChannel: selectedChannel ?? this.selectedChannel,
      forceReload: forceReload ?? this.forceReload,
      primaryChannel: primaryChannel ?? this.primaryChannel,
      channelOrder: channelOrder ?? this.channelOrder);

  @override
  List get props => [radioChannels, selectedChannel, forceReload, primaryChannel, channelOrder];
}
