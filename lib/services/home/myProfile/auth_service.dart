import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:tipapp/endpoints.dart';
import 'package:tipapp/models/home/myProfile/my_profile.dart';
import 'package:tipapp/services/access_token/access_token.dart';

class UserService {
  final String _baseUrl = EndPoints.baseUrl;
  final TokenStorage _tokenStorage = TokenStorage();

  // Fetch user details
  Future<User?> fetchUserDetails() async {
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

      if (response.statusCode == 200) {
        final Map<String, dynamic> data = jsonDecode(response.body);
        final userData = data['data'] as Map<String, dynamic>;
        return User.fromJson(userData);
      } else {
        if (kDebugMode) {
          print('Failed to load user details: ${response.reasonPhrase}');
        }
        return null;
      }
    } catch (e) {
      if (kDebugMode) {
        print('Exception occurred while fetching user details: $e');
      }
      return null;
    }
  }

  // Update user details
  Future<Map<String, dynamic>> updateUserDetails(
      Map<String, dynamic> userDetails) async {
    try {
      // Await the token retrieval
      final String? accessToken = await _tokenStorage.getToken();

      // Ensure we have a valid token
      if (accessToken == null) {
        if (kDebugMode) {
          print('No access token found');
        }
        throw Exception('No access token found');
      }

      var headers = {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $accessToken',
      };

      var request =
          http.Request('PATCH', Uri.parse('$_baseUrl/api/user-details/'));

      request.body = json.encode(userDetails);
      request.headers.addAll(headers);

      http.StreamedResponse response = await request.send();

      if (response.statusCode == 200) {
        final responseBody = await response.stream.bytesToString();
        return json.decode(responseBody);
      } else {
        if (kDebugMode) {
          print('Failed to update user details: ${response.reasonPhrase}');
        }
        throw Exception('Failed to update user details');
      }
    } catch (e) {
      if (kDebugMode) {
        print('Exception occurred while updating user details: $e');
      }
      throw Exception('Exception occurred while updating user details: $e');
    }
  }
}
