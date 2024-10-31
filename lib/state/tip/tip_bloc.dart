import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:equatable/equatable.dart';

part 'tip_event.dart';
part 'tip_state.dart';

class TipBloc extends Bloc<TipEvent, TipState> {
  TipBloc() : super(const TipState()) {
    on<SetScannedUserKeycloakId>((event, emit) {
      emit(state.copyWith(scannedUserKeycloakId: event.keycloakId));
    });
    on<ForceReload>((event, emit) async {
      emit(state.copyWith(forceReload: DateTime.now().millisecondsSinceEpoch));
    });
    on<Reset>((event, emit) async {
      emit(const TipState());
    });
  }
}
