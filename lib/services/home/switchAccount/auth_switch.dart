import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:tipapp/endpoints.dart';
import 'package:tipapp/models/home/switchAccount/switch_account_model.dart';
import 'package:tipapp/services/access_token/access_token.dart';

class UserService {
  final String _baseUrl = EndPoints.baseUrl;
  final TokenStorage _tokenStorage = TokenStorage();

  Future<UserDetails?> updateRole(String role) async {
    final String? accessToken = await _tokenStorage.getToken();
    var headers = {
      'Content-Type': 'application/json',
      'Authorization': 'Bearer $accessToken',
    };
    var body = json.encode({
      "Role": role,
    });

    var response = await http.patch(
      Uri.parse('$_baseUrl/api/user-details'),
      headers: headers,
      body: body,
    );

    if (response.statusCode == 200) {
      final Map<String, dynamic> data = jsonDecode(response.body);
      final userData = data['data'] as Map<String, dynamic>;
      return UserDetails.fromJson(userData);
    } else {
      if (kDebugMode) {
        print(response.reasonPhrase);
      }
      return null;
    }
  }
}
