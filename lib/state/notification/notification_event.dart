part of 'notification_bloc.dart';

abstract class NotificationEvent extends Equatable {
  const NotificationEvent();

  @override
  List<Object?> get props => [];
}

class FetchNotifications extends NotificationEvent {
  final int? page;
  const FetchNotifications({this.page});
}

class OnNotificationTap extends NotificationEvent {
  final BuildContext context;
  final NotificationItem notification;
  const OnNotificationTap(this.context, this.notification);
}

class MarkAllAsRead extends NotificationEvent {}

class InitializeListeners extends NotificationEvent {}

class ForceReload extends NotificationEvent {}

class Reset extends NotificationEvent {}
