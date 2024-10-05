import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:tipapp/models/login/firebase_user.dart';
import 'package:tipapp/models/login/social_user.dart';
import 'package:tipapp/models/login/user.dart';
import 'package:tipapp/models/register/register.dart';
import 'package:tipapp/models/register/user.dart';
import 'package:tipapp/services/access_token/access_token.dart';
import 'package:tipapp/services/firebase/firebase_util.dart';
import 'package:tipapp/services/register/auth_service.dart';
import 'package:validators/validators.dart';

class RegisterViewModel extends ChangeNotifier {
  final AuthService _authService = AuthService();
  final TokenStorage _tokenStorage = TokenStorage();

  AuthResponse? _authResponse;
  AuthResponse? get authResponse => _authResponse;

  ErrorResponse? _authErrorResponse;
  ErrorResponse? get authErrorResponse => _authErrorResponse;

  DetailUser? _authDetailResponse;
  DetailUser? get authDetailResponse => _authDetailResponse;

  String? _errorMessage;
  String? get errorMessage => _errorMessage;

  FirebaseUserModel? _firebaseUser;
  FirebaseUserModel? get firebaseUser => _firebaseUser;

  LoginResponse? _socialResponse;
  LoginResponse? get socialResponse => _socialResponse;

  AuthUser? _authUser;
  AuthUser? get authUser => _authUser;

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

  // Centralized error logging
  void _logError(String message) {
    if (kDebugMode) {
      print(message);
    }
  }

  // Set authentication state for email/password login
  void _setAuthState(AuthUser? user) {
    _authUser = user;
    FirebaseUtil().registerDevice(user?.keyCloakID ?? "");
    notifyListeners();
  }

  // Set Firebase user for social logins
  void _setFirebaseUser(FirebaseUserModel? user) {
    _firebaseUser = user;
    notifyListeners();
  }

  // Google Sign-In
  Future<void> signInWithGoogle() async {
    _setFirebaseUser(await _executeAuthOperation(_authService.signInWithGoogle));
  }

  // Facebook Sign-In
  Future<void> signInWithFacebook() async {
    _setFirebaseUser(await _executeAuthOperation(_authService.signInWithFacebook));
  }

  Future<void> signInWithApple() async {
    _setFirebaseUser(await _executeAuthOperation(_authService.signInWithApple));
  }

  Future<void> signSocialMapUp(String email) async {
    _socialResponse = null;
    try {
      // Call the signUp method from AuthService
      var result = await _authService.signUpMobile(email);

      if (result is LoginResponse) {
        _socialResponse = result; // Successful response
        _errorMessage = null;
        // Clear any previous error message
      }
    } catch (e) {
      _errorMessage = 'Sign-up failed: $e'; // Catch unexpected errors
      _socialResponse = null; // Clear authResponse in case of error
    } finally {
      final authUser = await _authService.fetchAuthUserDetails();
      if (authUser != null) {
        _setAuthState(AuthUser.fromJson(authUser));
      }
    }

    // Notify listeners (UI) of changes
    notifyListeners();
  }

  Future<void> signUp(String email, String password) async {
    try {
      // Call the signUp method from AuthService
      var result = await _authService.signUp(email, password);

      if (result is AuthResponse) {
        _authResponse = result; // Successful response
        _errorMessage = null; // Clear any previous error message
      } else if (result is ErrorResponse) {
        _authErrorResponse = result;
        _errorMessage = _authErrorResponse?.message;
      }
    } catch (e) {
      _errorMessage = 'Sign-up failed: $e'; // Catch unexpected errors
      _authResponse = null; // Clear authResponse in case of error
    }

    // Notify listeners (UI) of changes
    notifyListeners();
  }

  Future<void> _resetUserState() async {
    _authUser = null;
    _firebaseUser = null;
    _authResponse = null;
    _authErrorResponse = null;
    _errorMessage = null;
    _authDetailResponse = null;
    _socialResponse = null;
    FirebaseAuth.instance.signOut();
    try {
      // Clear secure storage asynchronously
      await _tokenStorage.deleteToken();
      await _tokenStorage.deleteUserRole();
      await _tokenStorage.deleteKeyCloakID();
      await _tokenStorage.deleteRoleTag();
    } catch (e) {
      print('Error clearing secure storage: $e');
    }
    notifyListeners();
  }

  // Sign out from all providers
  Future<void> signOut() async {
    await _authService.signOut();
    _resetUserState();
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
      if (_socialResponse != null) {
        try {
          final keyCloakID = _socialResponse!.data.userId;
          final token = _socialResponse!.data.idToken;
          final userEmail = _socialResponse!.data.email;

          _authDetailResponse = await _authService.detailSignUp(
            keyCloakID,
            userEmail,
            token,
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
        } catch (e, stackTrace) {
          print(stackTrace);
          _errorMessage = 'Detail sign-up failed: $e';
          _authDetailResponse = null; // Clear authDetailResponse in case of error
        }
      } else {
        _errorMessage = 'Sign-up is required before filling in details';
      }
    }
    final authUser = await _authService.fetchAuthUserDetails();
    if (authUser != null) {
      final authenticatedUser = AuthUser.fromJson(authUser);
      _setAuthState(authenticatedUser);
      await FirebaseUtil().registerDevice(authenticatedUser.keyCloakID);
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
