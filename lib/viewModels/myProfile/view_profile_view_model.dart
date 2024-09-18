import 'package:flutter/material.dart';
import 'package:tipapp/models/home/myProfile/my_profile.dart';
import 'package:tipapp/services/home/myProfile/auth_service.dart';

class ProfileViewModel extends ChangeNotifier {
  final UserService _userService = UserService();

  User? _user;
  String? _errorMessage;
  bool _isLoading = false;

  // Getters
  User? get user => _user;
  String? get errorMessage => _errorMessage;
  bool get isLoading => _isLoading;

  // Fetch user details method
  Future<void> fetchUserDetails() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      _user = await _userService.fetchUserDetails();
      if (_user == null) {
        _errorMessage = 'Failed to load user details.';
      }
    } catch (e) {
      _errorMessage = 'An error occurred: $e';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // Update user details method
  Future<void> updateUserDetails(Map<String, dynamic> updatedDetails) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final response = await _userService.updateUserDetails(updatedDetails);
      _user = User.fromJson(response[
          'data']); // Assuming User.fromJson is a method in your User model
    } catch (e) {
      _errorMessage = 'Failed to update user details: $e';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
