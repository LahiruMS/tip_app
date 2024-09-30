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
          _page++;
        }
        _isAsync = false;
        _setLoading(false);
        _setIsRefreshing(false);
      }
    } catch (e) {
          _isAsync = false;
      _setLoading(false);
      _setIsRefreshing(false);
      _setError('Error occurred: $e');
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
