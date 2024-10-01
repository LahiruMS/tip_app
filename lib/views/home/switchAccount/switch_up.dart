import 'package:flutter/material.dart';
import 'package:tipapp/models/home/switchAccount/switch_account_model.dart';
import 'package:tipapp/services/access_token/access_token.dart';
import 'package:tipapp/services/home/switchAccount/auth_switch.dart';

class UserViewModel extends ChangeNotifier {
  UserDetails? _userDetails;
  UserDetails? get userDetails => _userDetails;

  final UserService _userService = UserService();
  final TokenStorage _cacheService = TokenStorage();

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  Future<void> updateUserRole(String role) async {
    _isLoading = true;
    notifyListeners();

    try {
      _userDetails = await _userService.updateRole(role);
      await _cacheService.saveUserRole(role);
    } catch (e, stackTrace) {
      // You can log the error and stack trace or handle it appropriately here
      print('Error updating user role: $e');
      print('Stack trace: $stackTrace');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
