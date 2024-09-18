import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:tipapp/endpoints.dart';
import 'package:tipapp/models/login/user.dart';
import 'package:tipapp/services/access_token/access_token.dart';

class AuthService {
  final String _baseUrl = EndPoints.baseUrl;
  final TokenStorage _tokenStorage = TokenStorage();

  // Email/Password Login
  Future<AuthUser?> login(String email, String password) async {
    final String url = '$_baseUrl/api/auth/login';
    try {
      final response = await http.post(
        Uri.parse(url),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({'email': email, 'password': password}),
      );
      if (response.statusCode == 201) {
        final Map<String, dynamic> data = jsonDecode(response.body);
        final userData = data['user'] as Map<String, dynamic>?;
        final String? accessToken = data['access_token'];
        final String? userRole = userData?['Role'] as String?;
        final String? keyCloak = userData?['KeyCloakID'] as String?;
        if (accessToken != null) {
          // Store the access token securely
          await _tokenStorage.saveToken(accessToken);
        }
        if (userRole != null) {
          // Store the user role securely
          await _tokenStorage.saveUserRole(userRole);
        }
        if (keyCloak != null) {
          // Store the user role securely
          await _tokenStorage.saveKeyCloakID(keyCloak);
        }
        if (userData != null) {
          return AuthUser.fromJson(userData);
        }
      } else if (response.statusCode != 201) {
        final Map<String, dynamic> errorData = jsonDecode(response.body);
        final String errorMessage = errorData['message'];
        throw Exception(errorMessage);
      } else {
        _logError('Login failed with status code: ${response.statusCode}');
      }
    } catch (e) {
      _logError('An error occurred during login: $e');
      throw Exception(e.toString());
    }
    return null;
  }

  // Sign out from all providers
  Future<void> signOut() async {
    try {
      await _tokenStorage.deleteToken();
    } catch (e) {
      _logError('An error occurred during sign out: $e');
    }
  }

  // Centralized error logging
  void _logError(String message) {
    if (kDebugMode) {
      print(message);
    }
  }
}
