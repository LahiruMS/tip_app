import 'package:flutter/material.dart';
import 'package:tipapp/services/login/forgot_password_auth_service.dart';

class ForgotPasswordViewModel extends ChangeNotifier {
  final AuthService _authService = AuthService();

  String? _message;
  String? get message => _message;

  String? _errorMessage;
  String? get errorMessage => _errorMessage;

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  String? _email;
  String? get email => _email;

  String? _otp;
  String? get otp => _otp;

  void _setLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }

  Future<void> sendForgotPassword(String email) async {
    _setLoading(true);
    _email = email; // Store email for later use
    try {
      final response = await _authService.forgotPassword(email);
      _message = response.message;
      _errorMessage = null;
    } catch (e) {
      _errorMessage = 'Failed to send OTP: ${e.toString()}';
      _message = null;
    } finally {
      _setLoading(false);
    }
  }

  Future<void> verifyOTP(String otp) async {
    if (_email == null) {
      _errorMessage = 'Email is required to verify OTP.';
      notifyListeners();
      return;
    }

    _setLoading(true);
    try {
      final response =
          await _authService.verifyOTP(_email!, otp); // Pass email and OTP
      _message = response.message;
      _otp = otp; // Store OTP for later use
      _errorMessage = null;
    } catch (e) {
      _errorMessage = 'Failed to verify OTP: ${e.toString()}';
      _message = null;
    } finally {
      _setLoading(false);
    }
  }

  Future<void> resendOTP() async {
    if (_email == null) {
      _errorMessage = 'Email is required to resend OTP.';
      notifyListeners();
      return;
    }

    _setLoading(true);
    try {
      await sendForgotPassword(
          _email!); // Await the result of sendForgotPassword
      // Use the same messages as in sendForgotPassword
      _errorMessage = null; // Clear any previous errors
    } catch (e) {
      _errorMessage = 'Failed to resend OTP: ${e.toString()}';
      _message = null;
    } finally {
      _setLoading(false);
    }
  }

  Future<void> resetPassword(String newPassword) async {
    if (_email == null || _otp == null) {
      _errorMessage = 'Email and OTP are required to reset the password.';
      notifyListeners();
      return;
    }

    _setLoading(true);
    try {
      final response =
          await _authService.resetPassword(_email!, _otp!, newPassword);
      _message =
          response!.message; // Ensure that response has a message property
      _errorMessage = null;
    } catch (e) {
      _errorMessage = 'Failed to reset password: ${e.toString()}';
      _message = null;
    } finally {
      _setLoading(false);
    }
  }
}
