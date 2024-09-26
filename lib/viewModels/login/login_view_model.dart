import 'dart:io';

import 'package:device_info/device_info.dart';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:tipapp/models/login/firebase_user.dart';

import 'package:tipapp/models/login/user.dart';
import 'package:tipapp/models/login/firebase_user.dart';
import 'package:tipapp/services/login/auth_service.dart';

import 'package:tipapp/services/access_token/access_token.dart';

import 'package:tipapp/services/notifications/notificationApiService.dart';
import 'package:tipapp/utils/constants.dart';


class LoginViewModel extends ChangeNotifier {
  final AuthService _authService = AuthService();
   final NotificationApiService _notificationApiService = NotificationApiService();
  final TokenStorage _tokenStorage = TokenStorage();

  AuthUser? _authUser;
  FirebaseUserModel? _firebaseUser;
  String? _errorMessage;

  AuthUser? get authUser => _authUser;
  FirebaseUserModel? get firebaseUser => _firebaseUser;
  String? get errorMessage => _errorMessage;

  // Email and password login
  Future<void> login(String email, String password) async {
    _setAuthState(
        await _executeAuthOperation(() => _authService.login(email, password)));
  }

  // // Google Sign-In
  // Future<void> signInWithGoogle() async {
  //   _setFirebaseUser(
  //       await _executeAuthOperation(_authService.signInWithGoogle));
  // }

  // Facebook Sign-In
  Future<void> signInWithFacebook() async {
    _setFirebaseUser(await _executeAuthOperation(_authService.signInWithFacebook));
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

  Future<void> registerDevice(userId) async {
    var prefs = await SharedPreferences.getInstance();
    var token = prefs.getString(FIREBASE_TOKEN) ?? "";
    if (token != "") {
      final deviceDetails = await getDeviceInfo();
      await _notificationApiService.registerToken(token, deviceDetails["deviceId"], deviceDetails["deviceType"], userId);
    }
  }

  // Set authentication state for email/password login
  void _setAuthState(AuthUser? user) {
    _authUser = user;
    registerDevice(user?.keyCloakID ?? "");
    notifyListeners();
  }

  // Set Firebase user for social logins
  void _setFirebaseUser(FirebaseUserModel? user) {
    _firebaseUser = user;
    notifyListeners();
  }

  // Reset the state when signing out
  void _resetUserState() {
    _authUser = null;
    _firebaseUser = null;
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

  Future<Map<dynamic, dynamic>> getDeviceInfo() async {
    DeviceInfoPlugin deviceInfo = DeviceInfoPlugin();

    var deviceMap = {};
    if (Platform.isAndroid) {
      AndroidDeviceInfo androidInfo = await deviceInfo.androidInfo;
      String uniqueId = androidInfo.androidId; // Unique device ID
      String deviceType = "Android"; // Device type
      deviceMap["deviceType"] = deviceType;
      deviceMap["deviceId"] = uniqueId;
    } else if (Platform.isIOS) {
      IosDeviceInfo iosInfo = await deviceInfo.iosInfo;
      String uniqueId = iosInfo.identifierForVendor; // Unique device ID
      String deviceType = "iOS"; // Device type
      deviceMap["deviceType"] = deviceType;
      deviceMap["deviceId"] = uniqueId;
    }
    return deviceMap;
  }
}
