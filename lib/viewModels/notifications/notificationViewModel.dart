import 'package:flutter/material.dart';
import 'package:tipapp/models/notifications/notificationsResponse.dart';
import 'package:tipapp/services/notifications/notificationApiService.dart';

class NotificationViewModel extends ChangeNotifier {
  final NotificationApiService _notificationApiService =
      NotificationApiService();

  List<NotificationItem>? _notifications;
  String? _errorMessage;
  bool _isLoading = false;
  bool _isAsync = false;
  int _page = 1;
  bool _isRefreshing = false;
  final ScrollController _scrollController = ScrollController();
  List<NotificationItem>? get notifications => _notifications;
  String? get errorMessage => _errorMessage;
  bool get isLoading => _isLoading;
  bool get isRefreshing => _isRefreshing;
  bool get isAsync => _isAsync;
  int get page => _page;
  bool _hasUnreadNotifications = false;
  bool get hasUnreadNotifications => _hasUnreadNotifications;
  ScrollController get scrollController => _scrollController;

  /// Clears any previous data to prevent showing stale data.
  void clearData() {
    _page = 1;
    _notifications = null;
    _errorMessage = null;
    notifyListeners();
  }

  /// Fetches tips for service providers.
  Future<void> fetchNotifications() async {
    try {
      if (!_isLoading) {
        _setLoading(true);
        final response = await _notificationApiService.getNotifications(page);
        if (response.data?.items.isNotEmpty ?? false) {
          _notifications = [
            ...?_notifications, // Add existing items, if any
            ...?response.data?.items // Add new items, if available
          ];
          _hasUnreadNotifications = _notifications
                  ?.any((notification) => notification.isRead == false) ??
              false;
          _page++;
        }
        _isAsync = false;
        _setLoading(false);
        _setIsRefreshing(false);
        notifyListeners();
      }
    } catch (e) {
      _isAsync = false;
      _setLoading(false);
      _setIsRefreshing(false);
      _setError('Error occurred: $e');
    }
  }

  Future<void> markAllAsRead() async {
    try {
      await _notificationApiService.markAllNotificationsAsRead();

      // Update local state
      if (_notifications != null) {
        for (var notification in _notifications!) {
          notification.isRead = true;
        }
        _hasUnreadNotifications = false;
        notifyListeners();
      }
    } catch (e) {
      _setError('Error marking notifications as read: $e');
    }
  }

  Future<void> onNotificationClick(int notificationId) async {
    try {
      await markAllAsRead();
      // Additional logic for handling the clicked notification
      // For example, navigating to a specific screen based on the notification type
    } catch (e) {
      _setError('Error handling notification click: $e');
    }
  }

  /// Sets the loading state and notifies listeners.
  void _setLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }

  void _setIsRefreshing(bool value) {
    _isRefreshing = value;
    notifyListeners();
  }

  void setIsAsync(bool value) {
    _isAsync = value;
    notifyListeners();
  }

  void setPage(int page) {
    _page = page;
  }

  Future<void> fetchNotificationRefresh() async {
    if (!_isRefreshing) {
      clearData();
      _setIsRefreshing(true);
      await fetchNotifications();
    }
  }

  /// Sets an error message and notifies listeners.
  void _setError(String? message) {
    _errorMessage = message;
    notifyListeners();
  }

  void onScroll() {
    if (_scrollController.position.pixels ==
        _scrollController.position.maxScrollExtent) {
      fetchNotifications();
    }
  }
}
