import 'dart:convert';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_facebook_auth/flutter_facebook_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:http/http.dart' as http;
import 'package:sign_in_with_apple/sign_in_with_apple.dart';
import 'package:tipapp/endpoints.dart';
import 'package:tipapp/models/login/firebase_user.dart';
import 'package:tipapp/models/login/social_user.dart';
import 'package:tipapp/models/register/register.dart';
import 'package:tipapp/models/register/user.dart';
import 'package:tipapp/services/access_token/access_token.dart';
import 'package:tipapp/widgets/errorBarSnack/notification_pop.dart';

class AuthService {
  final String _baseUrl = EndPoints.baseUrl;
  final TokenStorage _tokenStorage = TokenStorage();
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final GoogleSignIn _googleSignIn = GoogleSignIn();
  final FacebookAuth _facebookAuth = FacebookAuth.instance;

  // Centralized error logging
  void _logError(String message) {
    if (kDebugMode) {
      print(message);
    }
  }

  // Fetch user details
  Future<Map<String, dynamic>?> fetchAuthUserDetails() async {
    try {
      // Await the token retrieval
      final String? accessToken = await _tokenStorage.getToken();

      // Ensure we have a valid token
      if (accessToken == null) {
        if (kDebugMode) {
          print('No access token found');
        }
        return null;
      }

      final headers = {
        'Authorization': 'Bearer $accessToken',
      };

      final response = await http.get(
        Uri.parse('$_baseUrl/api/user-details/me'),
        headers: headers,
      );

      final Map<String, dynamic> data = jsonDecode(response.body);

      if (response.statusCode == 200 && data['data'] != null) {
        final userData = data['data'] as Map<String, dynamic>;
        final String? userRole = userData?['Role'] as String?;
        final String? keyCloak = userData?['KeyCloakID'] as String?;
        if (userRole != null) {
          await _tokenStorage.saveUserRole(userRole);
        }
        if (keyCloak != null) {
          await _tokenStorage.saveKeyCloakID(keyCloak);
        }
        return userData;
      } else {
        if (kDebugMode) {
          print('Failed to load user details: ${response.reasonPhrase}');
        }
        return null;
      }
    } catch (e, stackTrace) {
      if (kDebugMode) {
        print('Exception occurred while fetching user details: $e');
        print('Exception occurred while fetching user details: $stackTrace');
      }
      return null;
    }
  }

// Google Sign-In
  Future<FirebaseUserModel?> signInWithGoogle() async {
    try {
      await _googleSignIn.signOut();
      final GoogleSignInAccount? googleUser = await _googleSignIn.signIn();
      if (googleUser == null) {
        _logError('Google sign-in was canceled by the user.');
        return null;
      }

      final GoogleSignInAuthentication googleAuth = await googleUser.authentication;
      final AuthCredential credential = GoogleAuthProvider.credential(
        accessToken: googleAuth.accessToken,
        idToken: googleAuth.idToken,
      );

      final UserCredential userCredential = await _auth.signInWithCredential(credential);
      final User? firebaseUser = userCredential.user;

      if (firebaseUser != null) {
        return FirebaseUserModel.fromFirebaseUser(firebaseUser);
      }
    } catch (e) {
      _logError('An error occurred during Google Sign-In: $e');
    }
    return null;
  }

  // Facebook Sign-In
  Future<FirebaseUserModel?> signInWithFacebook() async {
    try {
      final LoginResult loginResult = await _facebookAuth.login();
      if (loginResult.status == LoginStatus.success) {
        final OAuthCredential credential = FacebookAuthProvider.credential(
          loginResult.accessToken!.tokenString,
        );

        final UserCredential userCredential = await _auth.signInWithCredential(credential);
        final User? firebaseUser = userCredential.user;

        if (firebaseUser != null) {
          return FirebaseUserModel.fromFirebaseUser(firebaseUser);
        }
      } else {
        _logError("Facebook login failed: ${loginResult.message}");
      }
    } catch (e) {
      _logError('Error signing in with Facebook: $e');
    }
    return null;
  }

  Future<FirebaseUserModel?> signInWithApple() async {
    try {
      // Get the Apple ID credential
      final AuthorizationCredentialAppleID appleIDCredential = await SignInWithApple.getAppleIDCredential(
        scopes: [
          AppleIDAuthorizationScopes.email,
          AppleIDAuthorizationScopes.fullName,
        ],
      );

      // Create an OAuthCredential for Firebase
      final OAuthCredential credential = OAuthProvider("apple.com").credential(
        idToken: appleIDCredential.identityToken,
        accessToken: appleIDCredential.authorizationCode,
      );

      // Sign in with Firebase using the OAuth credential
      final UserCredential userCredential = await FirebaseAuth.instance.signInWithCredential(credential);
      final User? firebaseUser = userCredential.user;

      if (firebaseUser != null) {
        // Return a FirebaseUserModel (you should define fromFirebaseUser in your model)
        return FirebaseUserModel.fromFirebaseUser(firebaseUser);
      }
    } catch (e) {
      // Handle any errors here
      print('Error signing in with Apple: $e');
    }

    return null; // Return null if the sign-in fails
  }

  Future<LoginResponse?> signUpMobile(String email) async {
    final String url = '$_baseUrl/api/auth/sign-up-mobile';
    var headers = {
      'Content-Type': 'application/json',
    };

    try {
      var request = http.Request('POST', Uri.parse(url));
      request.body = json.encode({"email": email});
      request.headers.addAll(headers);

      http.StreamedResponse response = await request.send();
      final responseData = await response.stream.bytesToString();
      final decodedData = jsonDecode(responseData);

      if (response.statusCode == 200) {
        final String? accessToken = decodedData['data']['id_token'];
        if (accessToken != null) {
          await _tokenStorage.saveToken(accessToken);
        }

        return LoginResponse.fromJson(decodedData);
      } else {
        if (kDebugMode) {
          print('Failed with status code: ${response.statusCode}');
        }
        ErrorResponse errResponse = ErrorResponse.fromJson(json.decode(responseData));
        ToastNotification.showErrorToast(errResponse.message ?? "Sign-Up failed");
        return null;
      }
    } catch (e) {
      if (kDebugMode) {
        print('Error occurred: $e');
      }
      return null;
    }
  }

  Future<dynamic> signUp(String email, String password) async {
    var headers = {
      'Content-Type': 'application/json',
    };

    var request = http.Request('POST', Uri.parse('$_baseUrl/api/auth/sign-up'));
    request.body = json.encode({
      "email": email,
      "password": password,
    });
    request.headers.addAll(headers);

    http.StreamedResponse response = await request.send();
    if (response.statusCode == 201) {
      final responseData = await response.stream.bytesToString();
      final decodedData = jsonDecode(responseData);
      final String? accessToken = decodedData['access_token'];
      if (accessToken != null) {
        // Store the access token securely
        await _tokenStorage.saveToken(accessToken);
      }

      return AuthResponse.fromJson(decodedData);
    } else {
      var errorData = await response.stream.bytesToString();
      ErrorResponse errResponse = ErrorResponse.fromJson(json.decode(errorData));
      ToastNotification.showErrorToast(errResponse.message ?? "Sign-Up failed");
      return errResponse;
    }
  }

  // Sign out from all providers
  Future<void> signOut() async {
    try {
      await _auth.signOut();
      await _googleSignIn.signOut();
      // await _facebookAuth.logOut();
      await _tokenStorage.deleteToken();
    } catch (e) {
      _logError('An error occurred during sign out: $e');
    }
  }

  Future<DetailUser?> detailSignUp(
    String keyCloakID,
    String userEmail,
    String token,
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
    String? bankName,
    String? ibanNumber,
    String? paypalEmail,
  ) async {
    var headers = {
      'Content-Type': 'application/json',
      'Authorization': 'Bearer $token',
    };

    var request = http.Request('POST', Uri.parse('$_baseUrl/api/user-details'));

    try {
      if (userType == "sp") {
        request.body = json.encode({
          "KeyCloakID": keyCloakID,
          "FirstName": firstName,
          "LastName": lastName,
          "Address": address,
          "Email": userEmail,
          "Phone": phone,
          "Whatsapp": whatsapp,
          "Country": country,
          "City": city,
          "Bio": bio,
          "ProfilePictureURL": profilePictureURL,
          "DateOfBirth": dob,
          "Role": userType,
          "accountNumber": accountNumber,
          "bankName": bankName,
          "ibanNumber": ibanNumber,
          "paypalEmail": paypalEmail,
        });
      } else {
        request.body = json.encode({
          "KeyCloakID": keyCloakID,
          "FirstName": firstName,
          "LastName": lastName,
          "Address": address,
          "Email": userEmail,
          "Phone": phone,
          "Whatsapp": whatsapp,
          "Country": country,
          "City": city,
          "Bio": bio,
          "ProfilePictureURL": profilePictureURL,
          "DateOfBirth": dob,
          "Role": userType,
        });
      }

      request.headers.addAll(headers);

      http.StreamedResponse response = await request.send();
      final responseData = await response.stream.bytesToString();

      if (response.statusCode == 201) {
        final decodedData = jsonDecode(responseData)['data'];

        final String? userRole = decodedData?['Role'] as String?;
        final String? keyCloak = decodedData?['KeyCloakID'] as String?;
        if (userRole != null) {
          await _tokenStorage.saveUserRole(userRole);
        }
        if (keyCloak != null) {
          await _tokenStorage.saveKeyCloakID(keyCloak);
        }

        return DetailUser.fromJson(decodedData);
      } else {
        print("Request failed with status: ${response.statusCode}");
        print("Response reason: ${response.reasonPhrase}");
        print("Response data: $responseData");

        ErrorResponse errResponse = ErrorResponse.fromJson(json.decode(responseData));
        ToastNotification.showErrorToast(errResponse.message ?? "Detail sign-up failed");

        return null;
      }
    } catch (e) {
      // Catch any errors and log them

      print("Error occurred: $e");

      return null;
    }
  }
}
