part of 'profile_bloc.dart';

abstract class ProfileEvent {
  const ProfileEvent();
}

class PickImage extends ProfileEvent {
  final String path;

  const PickImage(this.path);
}

class Reset extends ProfileEvent {}