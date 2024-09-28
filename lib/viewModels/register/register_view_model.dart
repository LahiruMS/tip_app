import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:tipapp/models/register/register.dart';
import 'package:tipapp/models/register/user.dart';
import 'package:tipapp/services/register/auth_service.dart';
import 'package:validators/validators.dart';

class RegisterViewModel extends ChangeNotifier {
  final AuthService _authService = AuthService();

  AuthResponse? _authResponse;
  AuthResponse? get authResponse => _authResponse;

  ErrorResponse? _authErrorResponse;
  ErrorResponse? get authErrorResponse => _authErrorResponse;

  DetailUser? _authDetailResponse;
  DetailUser? get authDetailResponse => _authDetailResponse;

  String? _errorMessage;
  String? get errorMessage => _errorMessage;

  Future<void> signUp(String email, String password) async {
    try {
      // Call the signUp method from AuthService
      var result = await _authService.signUp(email, password);

      if (result is AuthResponse) {
        _authResponse = result; // Successful response
        _errorMessage = null; // Clear any previous error message
      } else if (result is ErrorResponse) {
        _authErrorResponse = result;
        _errorMessage = null;
      }
    } catch (e) {
      _errorMessage = 'Sign-up failed: $e'; // Catch unexpected errors
      _authResponse = null; // Clear authResponse in case of error
    }

    // Notify listeners (UI) of changes
    notifyListeners();
  }

  Future<void> detailSignUp(
      // String username,
      String firstName,
      String lastName,
      String address,
      String dob,
      String phone,
      String whatsapp,
      String country,
      String city,
      String bio,
      String userType,
      String profilePictureURL,
      String? accountNumber,
      String? ibanNumber,
      String? paypalEmail,
      String? bankName) async {
    if (_authResponse != null) {
      try {
        final keyCloakID = _authResponse!.user.userId;
        final token = _authResponse!.accessToken;
        final userEmail = _authResponse!.user.email;

        _authDetailResponse = await _authService.detailSignUp(
          keyCloakID,
          userEmail,
          token,
          // username,
          firstName,
          lastName,
          address,
          dob,
          phone,
          whatsapp,
          country,
          city,
          bio,
          userType,
          profilePictureURL,
          accountNumber,
          bankName,
          ibanNumber,
          paypalEmail,
        );
        _errorMessage = null; // Clear any previous error message
      } catch (e) {
        _errorMessage = 'Detail sign-up failed: $e';
        _authDetailResponse = null; // Clear authDetailResponse in case of error
      }
    } else {
      _errorMessage = 'Sign-up is required before filling in details';
    }
    notifyListeners();
  }

  void saveBankInformation(
      {required String bankName,
      required String accountNumber,
      required String ibanNumber,
      required String paypalEmail,
      required String username,
      required String firstName,
      required String lastName,
      required String address,
      required String dob,
      required String phone,
      required String whatsapp,
      required String country,
      required String city,
      required String bio,
      required String userType,
      required String profilePictureURL}) {}
}

String? validatePassword(String? password) {
  if (password == null || password.isEmpty) {
    return 'Password is required';
  }
  if (password.length < 6) {
    return 'Password must be at least 6 characters long';
  }
  if (!RegExp(r'[A-Z]').hasMatch(password)) {
    return 'Password must contain at least one uppercase letter';
  }
  if (!RegExp(r'[0-9]').hasMatch(password)) {
    return 'Password must contain at least one number';
  }
  if (!RegExp(r'[a-z]{1,}').hasMatch(password)) {
    return 'Password must contain at least one lowercase letters';
  }
  return null;
}

String? validateUsername(String? username) {
  if (username == null || username.isEmpty) {
    return null; // No error if the email is not provided
  }

  if (!isEmail(username)) {
    return 'Enter a valid email'; // Return error if email is invalid
  }

  return null; // Return null if the email is valid
}

// Validator functions
String? validatedUsername(String? value) {
  if (value == null || value.isEmpty) {
    return 'Username is required';
  }
  if (value.contains(' ')) {
    return 'Username should not contain spaces';
  }
  return null;
}

String? validatedFirstName(String? value) {
  if (value == null || value.isEmpty) {
    return 'First Name is required';
  }
  if (!RegExp(r'^[a-zA-Z\s]+$').hasMatch(value)) {
    return 'Only Alphabets';
  }
  return null;
}

String? validatedName(String? value) {
  if (value == null || value.isEmpty) {
    return 'Name is required';
  }
  if (!RegExp(r'^[a-zA-Z\s]+$').hasMatch(value)) {
    return 'Only Alphabets';
  }
  return null;
}

String? validatedLastName(String? value) {
  if (value == null || value.isEmpty) {
    return 'Last Name is required';
  }
  if (!RegExp(r'^[a-zA-Z\s]+$').hasMatch(value)) {
    return 'Only Alphabets';
  }
  return null;
}

// Common helper function to validate the phone number format and length
String? _validatePhoneNumberFormat(String value) {
  // Regular expression to allow digits, spaces, dashes, parentheses, and plus symbol
  final phoneNumberRegExp = RegExp(r'^[0-9\s\-\+\(\)]+$');

  // Check if the phone number contains valid characters
  if (!phoneNumberRegExp.hasMatch(value)) {
    return 'Phone Number contains invalid characters';
  }

  // Remove non-digit characters for length validation
  final digitsOnly = value.replaceAll(RegExp(r'[^\d]'), '');

  // Check minimum length (7 digits) and maximum length (15 digits) according to E.164 standard
  if (digitsOnly.length < 7 || digitsOnly.length > 15) {
    return 'Phone Number must be between 7 and 15 digits';
  }

  return null; // No validation errors
}

// Validation for required phone numbers
String? validatedRequiredPhoneNumber(String? value) {
  if (value == null || value.isEmpty) {
    return 'Phone Number is required';
  }

  // Call the common format validation function
  return _validatePhoneNumberFormat(value);
}

// Validation for optional phone numbers
String? validatedOptionalPhoneNumber(String? value) {
  // If the phone number is optional and not provided, skip further validation
  if (value == null || value.isEmpty) {
    return null;
  }

  // Call the common format validation function
  return _validatePhoneNumberFormat(value);
}

String? validatedAddress(String? value) {
  if (value == null || value.isEmpty) {
    return 'Address is required';
  }
  return null;
}

String? validatedCountry(String? value) {
  if (value == null || value.isEmpty) {
    return 'Country is required';
  }
  if (!RegExp(r'^[a-zA-Z\s]+$').hasMatch(value)) {
    return 'Only Alphabets';
  }
  return null;
}

String? validatedCity(String? value) {
  if (value == null || value.isEmpty) {
    return 'City is required';
  }
  if (!RegExp(r'^[a-zA-Z\s]+$').hasMatch(value)) {
    return 'Only Alphabets';
  }
  return null;
}

