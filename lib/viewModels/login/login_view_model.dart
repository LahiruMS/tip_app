import 'package:flutter/foundation.dart';
import 'package:tipapp/models/login/user.dart';
import 'package:tipapp/services/access_token/access_token.dart';
import 'package:tipapp/services/login/auth_service.dart';

class LoginViewModel extends ChangeNotifier {
  final AuthService _authService = AuthService();
  final TokenStorage _tokenStorage = TokenStorage();

  AuthUser? _authUser;
  String? _errorMessage;

  AuthUser? get authUser => _authUser;
  String? get errorMessage => _errorMessage;

  // Email and password login
  Future<void> login(String email, String password) async {
    _setAuthState(
        await _executeAuthOperation(() => _authService.login(email, password)));
  }

  // Sign out from all providers
  Future<void> signOut() async {
    await _authService.signOut();
    _resetUserState();
  }

  Future<T?> _executeAuthOperation<T>(Future<T?> Function() operation) async {
    try {
      _errorMessage = null; // Clear previous error messages
      final result = await operation();
      return result;
    } catch (e) {
      String errorMessage = e.toString();

      // Check if the error message contains "Exception: " and remove it
      if (errorMessage.contains('Exception: ')) {
        errorMessage = errorMessage.split('Exception: ').last;
      }

      _logError('Authentication error: $errorMessage');
      _errorMessage = errorMessage; // Set the cleaned error message
      notifyListeners(); // Notify listeners about the error state
      return null; // Return null in case of error
    }
  }

  // Set authentication state for email/password login
  void _setAuthState(AuthUser? user) {
    _authUser = user;
    notifyListeners();
  }

  // Reset the state when signing out
  void _resetUserState() {
    _authUser = null;
    // Clear secure storage
    _tokenStorage.deleteToken();
    _tokenStorage.deleteUserRole();
    _tokenStorage.deleteKeyCloakID();
    _tokenStorage.deleteRoleTag();
    notifyListeners();
  }

  // Centralized error logging
  void _logError(String message) {
    if (kDebugMode) {
      print(message);
    }
  }
}
