import 'dart:convert';
import 'package:tipapp/endpoints.dart';
import 'package:http/http.dart' as http;
import 'package:flutter/foundation.dart';
import 'package:tipapp/models/login/user.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:tipapp/models/login/firebase_user.dart';
import 'package:tipapp/services/access_token/access_token.dart';
import 'package:flutter_facebook_auth/flutter_facebook_auth.dart';

class AuthService {
  final String _baseUrl = EndPoints.baseUrl;
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final GoogleSignIn _googleSignIn = GoogleSignIn();
  final FacebookAuth _facebookAuth = FacebookAuth.instance;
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

  // // Google Sign-In
  // Future<FirebaseUserModel?> signInWithGoogle() async {
  //   try {
  //     final GoogleSignInAccount? googleUser = await _googleSignIn.signIn();
  //     if (googleUser == null) {
  //       _logError('Google sign-in was canceled by the user.');
  //       return null;
  //     }

  //     final GoogleSignInAuthentication googleAuth =
  //         await googleUser.authentication;
  //     final AuthCredential credential = GoogleAuthProvider.credential(
  //       accessToken: googleAuth.accessToken,
  //       idToken: googleAuth.idToken,
  //     );

  //     final UserCredential userCredential =
  //         await _auth.signInWithCredential(credential);
  //     final User? firebaseUser = userCredential.user;

  //     if (firebaseUser != null) {
  //       // const email = firebaseUser.email;
  //       // signUpMobile();
  //       return FirebaseUserModel.fromFirebaseUser(firebaseUser);
  //     }
  //   } catch (e) {
  //     _logError('An error occurred during Google Sign-In: $e');
  //   }
  //   return null;
  // }

  // // Facebook Sign-In
  // Future<FirebaseUserModel?> signInWithFacebook() async {
  //   try {
  //     final LoginResult loginResult = await _facebookAuth.login();
  //     if (loginResult.status == LoginStatus.success) {
  //       final OAuthCredential credential = FacebookAuthProvider.credential(
  //         loginResult.accessToken!.tokenString,
  //       );

  //       final UserCredential userCredential =
  //           await _auth.signInWithCredential(credential);
  //       final User? firebaseUser = userCredential.user;

  //       if (firebaseUser != null) {
  //         return FirebaseUserModel.fromFirebaseUser(firebaseUser);
  //       }
  //     } else {
  //       _logError("Facebook login failed: ${loginResult.message}");
  //     }
  //   } catch (e) {
  //     _logError('Error signing in with Facebook: $e');
  //   }
  //   return null;
  // }

  // Sign out from all providers
  Future<void> signOut() async {
    try {
      // await _auth.signOut();
      // await _googleSignIn.signOut();
      // await _facebookAuth.logOut();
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
