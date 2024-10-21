import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:tipapp/state/ui/loader/loader_bloc.dart';
import 'package:tipapp/utils/utils.dart';

part 'main_event.dart';
part 'main_state.dart';

class MainBloc extends Bloc<MainEvent, MainState> {
  MainBloc() : super(const MainState()) {
    on<CheckLoginStatus>((event, emit) async {
      final isLoggedIn = await Cache.retrieve("isLoggedIn");
      if (!event.context.mounted) return;
      final loader = event.context.read<LoaderBloc>();
      loader.add(const SetLoading(false));
      loader.add(const SetOpaque(false));
      if (isLoggedIn == "true") {
        emit(state.copyWith(isLoggedIn: true));
      }
    });
  }
}
