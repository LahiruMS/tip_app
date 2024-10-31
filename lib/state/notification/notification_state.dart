part of 'notification_bloc.dart';

class NotificationState extends Equatable {
  late final PagingController<int, NotificationItem> pagingController;
  final bool loading;
  final int? forceReload;

  NotificationState({PagingController<int, NotificationItem>? pagingController, this.loading = true, this.forceReload}) {
    this.pagingController = pagingController ?? PagingController(firstPageKey: 1);
  }

  NotificationState copyWith({PagingController<int, NotificationItem>? pagingController, bool? loading, int? forceReload}) => NotificationState(
        pagingController: pagingController ?? this.pagingController,
        loading: loading ?? this.loading,
        forceReload: forceReload ?? this.forceReload,
      );

  bool hasUnreadNotifications() {
    return pagingController.itemList?.any((element) => !element.isRead) ?? false;
  }

  @override
  List get props => [pagingController, loading, forceReload];
}
