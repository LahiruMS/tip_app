import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:tipapp/endpoints.dart';
import 'package:tipapp/models/login/forgot_password.dart';

class AuthService {
  final String _baseUrl = EndPoints.baseUrl;

  Future<ForgotPasswordResponse> forgotPassword(String email) async {
    final url = Uri.parse('$_baseUrl/api/auth/forgot-password');
    final headers = {
      'Content-Type': 'application/json',
    };
    final body = json.encode({'email': email});

    final response = await http.post(url, headers: headers, body: body);

    if (response.statusCode == 201) {
      final jsonResponse = json.decode(response.body);
      return ForgotPasswordResponse.fromJson(jsonResponse);
    } else {
      throw Exception('Failed to send OTP: ${response.reasonPhrase}');
    }
  }

  Future<ForgotPasswordResponse> verifyOTP(String email, String otp) async {
    final headers = {
      'Content-Type': 'application/json',
    };

    final response = await http.post(
      Uri.parse('$_baseUrl/api/auth/verify-otp'),
      headers: headers,
      body: json.encode({
        'email': email,
        'otp': otp,
      }),
    );

    if (response.statusCode == 201) {
      final data = json.decode(response.body);
      return ForgotPasswordResponse.fromJson(data);
    } else {
      throw Exception('Failed to verify OTP: ${response.reasonPhrase}');
    }
  }

  Future<ForgotPasswordResponse?> resetPassword(
      String email, String otp, String newPassword) async {
    final headers = {
      'Content-Type': 'application/json',
    };

    final response = await http.post(
      Uri.parse('$_baseUrl/api/auth/reset-password'),
      headers: headers,
      body: json.encode({
        'email': email,
        'otp': otp,
        'newPassword': newPassword,
      }),
    );

    if (response.statusCode == 201) {
      final responseData = json.decode(response.body);
      return ForgotPasswordResponse.fromJson(responseData);
    } else {
      throw Exception('Failed to reset password: ${response.reasonPhrase}');
    }
  }
}
