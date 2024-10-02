// user_service.dart
import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:tipapp/endpoints.dart';
import 'package:tipapp/models/home/myProfile/my_profile.dart';
import 'package:tipapp/models/home/qr/tip_review_model.dart';
import 'package:tipapp/services/access_token/access_token.dart';
import 'package:tipapp/widgets/errorBarSnack/notification_pop.dart';

class UserService {
  final String _baseUrl = EndPoints.baseUrl;
  final TokenStorage _tokenStorage = TokenStorage();

  Future<User?> fetchUserDetails(String? keyCloakID) async {
    final String? accessToken = await _tokenStorage.getToken();
    final String url = '$_baseUrl/api/user-details/keycloak/$keyCloakID';
    final headers = {
      'Authorization': 'Bearer $accessToken',
    };

    final response = await http.get(
      Uri.parse(url),
      headers: headers,
    );
    if (response.statusCode == 200) {
      final Map<String, dynamic> data = jsonDecode(response.body)['data'];
      return User.fromJson(data);
    } else if (response.statusCode != 200) {
      final Map<String, dynamic> errorData = jsonDecode(response.body);
      final String errorMessage = errorData['message'];
      throw Exception(errorMessage);
    } else {
      // Handle errors or return null
      if (kDebugMode) {
        print('Failed to load user details: ${response.reasonPhrase}');
      }
      return null;
    }
  }

  Future<Map<String, dynamic>> createTip(
      {required String? tipperID,
      String? serviceProviderID,
      required String tipDate,
      required int rating,
      required String comment,
      required double amount}) async {
    final String? accessToken = await _tokenStorage.getToken();
    final String url = '$_baseUrl/api/tip-management';

    final headers = {
      'Content-Type': 'application/json',
      'Authorization': 'Bearer $accessToken',
    };

    final response = await http.post(
      Uri.parse(url),
      headers: headers,
      body: jsonEncode({
        "TipperID": tipperID,
        "ServiceProviderID": serviceProviderID,
        "Amount": amount,
        "TipDate": tipDate,
        "Review": comment,
        "Rating": rating,
        "Currency": "AED"
      }),
    );

    if (response.statusCode == 201 || response.statusCode == 200) {
      final responseBody = json.decode(response.body);
      return {'success': true, 'data': TipModel.fromJson(responseBody['data'])};
    } else if (response.statusCode == 400) {
      final responseBody = json.decode(response.body);
      return {
        'success': false,
        'error': responseBody['message'] ?? 'Unknown error occurred'
      };
    } else {
      final errorBody = json.decode(response.body);
      return {
        'success': false,
        'error': errorBody['message'] ?? 'Unknown error occurred'
      };
    }
  }
}
