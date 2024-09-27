import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:tipapp/endpoints.dart';
import 'package:tipapp/models/register/register.dart';
import 'package:tipapp/models/register/user.dart';
import 'package:tipapp/services/access_token/access_token.dart';

class AuthService {
  final String _baseUrl = EndPoints.baseUrl;
  final TokenStorage _tokenStorage = TokenStorage();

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
      var jsonError = json.decode(errorData);
      return ErrorResponse.fromJson(jsonError);
    }
  }

  Future<DetailUser?> detailSignUp(
    String keyCloakID,
    String userEmail,
    String token,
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
    String? bankName,
    String? ibanNumber,
    String? paypalEmail,
  ) async {
    var headers = {
      'Content-Type': 'application/json',
      'Authorization': 'Bearer $token',
    };

    var request = http.Request('POST', Uri.parse('$_baseUrl/api/user-details'));
    if (userType == "sp") {
      request.body = json.encode({
        "KeyCloakID": keyCloakID,
        "Username": username,
        // "Username": username,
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
        // "Username": username,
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

    if (response.statusCode == 201) {
      final responseData = await response.stream.bytesToString();
      final decodedData = jsonDecode(responseData)['data'];
      final String? userRole = decodedData?['Role'] as String?;
      final String? keyCloak = decodedData?['KeyCloakID'] as String?;
      if (userRole != null) {
        // Store the user role securely
        await _tokenStorage.saveUserRole(userRole);
      }
      if (keyCloak != null) {
        // Store the user role securely
        await _tokenStorage.saveKeyCloakID(keyCloak);
      }
      return DetailUser.fromJson(decodedData);
    } else {
      if (kDebugMode) {
        print(response.reasonPhrase);
      }
      return null;
    }
  }
}
