import 'dart:io';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:image_picker/image_picker.dart';
import 'package:tipapp/services/user/model/user.dart';

part 'profile_event.dart';
part 'profile_state.dart';

class ProfileBloc extends Bloc<ProfileEvent, ProfileState> {
  ProfileBloc() : super(ProfileState()) {
    on<PickImage>((event, emit) async {
      emit(state.copyWith(pickedImage: File(event.path)));
    });
    on<Reset>((event, emit) async {
      emit(ProfileState());
    });
  }
}
