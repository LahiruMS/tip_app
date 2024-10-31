part of 'qr_bloc.dart';

abstract class QREvent extends Equatable {
  const QREvent();

  @override
  List<Object?> get props => [];
}

class ToggleShowScanner extends QREvent {}

class Reset extends QREvent {}
