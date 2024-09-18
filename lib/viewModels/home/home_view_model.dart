import 'package:flutter/foundation.dart';
import 'package:tipapp/services/access_token/access_token.dart';

class HomeViewModel extends ChangeNotifier {
  final TokenStorage _tokenStorage;

  String? _userRole;
  String? get userRole => _userRole;

  HomeViewModel(this._tokenStorage) {
    _loadUserRole();
  }

  Future<void> _loadUserRole() async {
    try {
      _userRole = await _tokenStorage.getUserRole();
      if (kDebugMode) {
        print(_userRole);
      }
      notifyListeners(); // Notify listeners when role is loaded
    } catch (e) {
      // Handle error (e.g., log it or show an error message)
      if (kDebugMode) {
        print('Error loading user role: $e');
      }
    }
  }

  void switchRole(String newRole) {
    _userRole = newRole;
    notifyListeners();
  }
  // Add any additional methods needed for your HomeViewModel
  // For example, methods to handle user interactions, fetch data, etc.
}
