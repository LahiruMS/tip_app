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
    } catch (e, stackTrace) {
      if (kDebugMode) {
        print('Exception occurred while fetching user details: $e');
        print('Exception occurred while fetching user details: $stackTrace');
      }
      return null;
    }
  }

  // Update user details
  Future<Map<String, dynamic>> updateUserDetails(
      Map<String, dynamic> userDetails) async {
    try {
      final String? accessToken = await _getAccessToken();

      if (accessToken == null) {
        throw Exception('No access token found');
      }

      final response = await _sendPatchRequest(userDetails, accessToken);

      if (response.statusCode == 200) {
        final responseBody = await response.stream.bytesToString();
        return json.decode(responseBody);
      } else {
        final errorResponse = await response.stream.bytesToString();
        throw _parseErrorResponse(errorResponse);
      }
    } catch (e, stackTrace) {
      if (kDebugMode) {
        print('Exception occurred: $e');
        print('StackTrace: $stackTrace');
      }
      throw Exception('Exception occurred while updating user details: $e');
    }
  }

// Helper function to get access token
  Future<String?> _getAccessToken() async {
    final String? accessToken = await _tokenStorage.getToken();
    if (accessToken == null) {
      if (kDebugMode) {
        print('No access token found');
      }
    }
    return accessToken;
  }

// Helper function to send the PATCH request
  Future<http.StreamedResponse> _sendPatchRequest(
      Map<String, dynamic> userDetails, String accessToken) async {
    var headers = {
      'Content-Type': 'application/json',
      'Authorization': 'Bearer $accessToken',
    };

    var request =
        http.Request('PATCH', Uri.parse('$_baseUrl/api/user-details/'));
    request.body = json.encode(userDetails);
    request.headers.addAll(headers);

    return await request.send();
  }

// Helper function to parse error response
  Exception _parseErrorResponse(String errorResponse) {
    try {
      final errorBody = json.decode(errorResponse);
      if (kDebugMode) {
        print('Error: ${errorBody['message'] ?? 'Unknown error occurred'}');
      }
      return Exception(errorBody['message'] ?? 'Failed to update user details');
    } catch (e) {
      if (kDebugMode) {
        print('Failed to parse error response: $errorResponse');
      }
      return Exception('Failed to update user details');
    }
  }
}
