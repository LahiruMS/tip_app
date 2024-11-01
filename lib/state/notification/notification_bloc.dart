import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:equatable/equatable.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:tipapp/components/common/core/core.dart';
import 'package:tipapp/routes/routes.dart';
import 'package:tipapp/services/notification/notification.service.dart';
import 'package:tipapp/services/user/user.service.dart';
import 'package:tipapp/state/auth/auth_bloc.dart';
import 'package:tipapp/utils/pagination.dart';

part 'notification_event.dart';
part 'notification_state.dart';

class NotificationBloc extends Bloc<NotificationEvent, NotificationState> {
  NotificationBloc() : super(NotificationState()) {
    on<FetchNotifications>((event, emit) async {
      state.pagingController.processRequest(NotificationService.getNotifications, event.page);
    });
    on<OnNotificationTap>((event, emit) async {
      final authBloc = BlocProvider.of<AuthBloc>(event.context);
      final currentUser = authBloc.state.currentUser!;
      final activeRole = authBloc.state.activeRole!;
      if (event.notification.title == "New Tip Received") {
        if (currentUser.role == UserRole.SERVICE_PROVIDER || (currentUser.role == UserRole.BOTH && activeRole == UserRole.SERVICE_PROVIDER)) {
          Navigator.pushReplacementNamed(
            event.context,
            Routes.balance,
          );
        } else if (currentUser.role == UserRole.TIPPER) {
          Toast.error(AppLocalizations.of(event.context)!.youShouldBeAServiceProvider);
        } else if (currentUser.role == UserRole.BOTH && activeRole == UserRole.TIPPER) {
          Toast.error(AppLocalizations.of(event.context)!.youShouldSwitchAsASPToOpenThisNotification);
        }
      } else if (event.notification.title == "New Comment Added") {
        if (currentUser.role == UserRole.TIPPER || (currentUser.role == UserRole.BOTH && activeRole == UserRole.TIPPER)) {
          Navigator.pushReplacementNamed(
            event.context,
            Routes.reviews,
          );
        } else if (currentUser.role == UserRole.SERVICE_PROVIDER) {
          Toast.error(AppLocalizations.of(event.context)!.youShouldBeATipper);
        } else if (currentUser.role == UserRole.BOTH && activeRole == UserRole.SERVICE_PROVIDER) {
          Toast.error(AppLocalizations.of(event.context)!.youShouldSwitchAsATPToOpenThisNotification);
        }
      }
    });
    on<MarkAllAsRead>((event, emit) async {
      await NotificationService.markAllAsRead();
      for (final notification in state.pagingController.itemList ?? []) {
        notification.markAsRead();
      }
      add(ForceReload());
    });
    on<InitializeListeners>((event, emit) async {
      state.pagingController.addPageRequestListener((pageKey) {
        add(FetchNotifications(page: pageKey));
      });
    });
    on<ForceReload>((event, emit) async {
      emit(state.copyWith(forceReload: DateTime.now().millisecondsSinceEpoch));
    });
    on<Reset>((event, emit) async {
      emit(NotificationState());
      add(InitializeListeners());
    });
    add(InitializeListeners());
  }
}
