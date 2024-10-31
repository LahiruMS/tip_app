import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';

part 'qr_event.dart';
part 'qr_state.dart';

class QRBloc extends Bloc<QREvent, QRState> {
  QRBloc() : super(const QRState()) {
    on<ToggleShowScanner>((event, emit) async {
      emit(state.copyWith(showScanner: !state.showScanner));
    });
    on<Reset>((event, emit) async {
      emit(const QRState());
    });
  }
}
