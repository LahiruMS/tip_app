import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:equatable/equatable.dart';
import 'package:tipapp/components/common/core/core.dart';
import 'package:tipapp/routes/routes.dart';
import 'package:tipapp/services/tip/tip.service.dart';
import 'package:tipapp/services/user/user.service.dart';
import 'package:tipapp/state/auth/auth_bloc.dart';
import 'package:tipapp/types/server_data.dart';

part 'tip_event.dart';
part 'tip_state.dart';

class TipBloc extends Bloc<TipEvent, TipState> {
  TipBloc() : super(TipState()) {
    on<SetScannedUserKeycloakId>((event, emit) async {
      emit(state.copyWith(scannedUserKeycloakId: event.keycloakId));
      emit(state.copyWith(scannedUser: state.scannedUser.copyWith(loading: true)));
      try {
        final user = await UserService.getUserByID(event.keycloakId, silent: true);
        if (user != null) {
          emit(state.copyWith(scannedUser: state.scannedUser.copyWith(data: user, loading: false, error: null)));
        } else {
          emit(state.copyWith(scannedUser: state.scannedUser.copyWith(loading: false, error: null)));
        }
      } catch (error) {
        emit(state.copyWith(scannedUser: state.scannedUser.copyWith(loading: false, error: error.toString())));
      }
    });
    on<SetRating>((event, emit) {
      emit(state.copyWith(rating: event.rating));
    });
    on<SetTipAmount>((event, emit) {
      emit(state.copyWith(tipAmount: event.tipAmount.clamp(1, 999999)));
    });
    on<OnPlusTipAmount>((event, emit) {
      add(SetTipAmount(state.tipAmount + 10));
    });
    on<OnMinusTipAmount>((event, emit) {
      add(SetTipAmount(state.tipAmount - 10));
    });
    on<OnSubmit>((event, emit) async {
      emit(state.copyWith(isSubmitting: true));
      if (state.rating > 0) {
        final currentUser = event.context.read<AuthBloc>().state.currentUser;
        final response = await TipService.createTip(
          tipperID: currentUser!.keyCloakID,
          serviceProviderID: state.scannedUser.data!.keyCloakID,
          date: DateTime.now().toUtc().toIso8601String(),
          rating: state.rating.toInt(),
          comment: state.reviewController.text,
          amount: state.tipAmount,
        );
        if (response != null) {
          add(Reset());
          if (event.context.mounted) {
            Toast.success(AppLocalizations.of(event.context)!.tipSent);
            Navigator.pushNamedAndRemoveUntil(event.context, Routes.tipSuccess, (route) => route.isFirst);
          }
        }
      } else {
        Toast.error(AppLocalizations.of(event.context)!.reviewStarSelectionIsRequired);
      }
      emit(state.copyWith(isSubmitting: false));
    });
    on<ResetTipInputs>((event, emit) {
      emit(state.copyWith(tipAmount: 10, rating: 0, reviewController: TextEditingController()));
    });
    on<ForceReload>((event, emit) {
      emit(state.copyWith(forceReload: DateTime.now().millisecondsSinceEpoch));
    });
    on<Reset>((event, emit) {
      emit(TipState());
    });
  }
}
