part of 'qr_bloc.dart';

class QRState extends Equatable {
  final bool showScanner;

  const QRState({this.showScanner = false});

  QRState copyWith({bool? showScanner}) => QRState(
        showScanner: showScanner ?? this.showScanner,
      );

  @override
  List get props => [showScanner];
}
