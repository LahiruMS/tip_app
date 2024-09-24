import 'package:flutter/material.dart';
import 'package:tipapp/models/home/switchAccount/switch_account_model.dart';
import 'package:tipapp/services/home/switchAccount/auth_switch.dart';

class UserViewModel extends ChangeNotifier {
  UserDetails? _userDetails;
  UserDetails? get userDetails => _userDetails;

  final UserService _userService = UserService();

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  Future<void> updateUserRole(String role) async {
    _isLoading = true;
    notifyListeners();

    _userDetails = await _userService.updateRole(role);

    _isLoading = false;
    notifyListeners();
  }
}
