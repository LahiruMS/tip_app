import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:tipapp/endpoints.dart';
import 'package:tipapp/models/home/tipBalance/error.dart';
import 'package:tipapp/models/home/tipBalance/tip_balance_model.dart';
import 'package:tipapp/models/home/tipHistory/tip_history_tp_model.dart';
import 'package:tipapp/models/home/tipHistory/tip_history_sp_model.dart';
import 'package:tipapp/models/home/tipHistory/view_balance_model.dart';
import 'package:tipapp/models/register/user.dart';
import 'package:tipapp/services/access_token/access_token.dart';

class TipService {
  final String _baseUrl = EndPoints.baseUrl;
  final TokenStorage _tokenStorage = TokenStorage();

  /// Fetches tips for service providers.
  ///
  /// Returns a [ResponseModel] on success or `null` if there is an error.
  Future<ResponseModel?> fetchTips() async {
    final String? accessToken = await _tokenStorage.getToken();
    final headers = _buildHeaders(accessToken);

    try {
      final response = await http.get(
        Uri.parse('$_baseUrl/api/tip-management/service-provider'),
        headers: headers,
      );

      return _handleResponse<ResponseModel>(
        response,
        (data) => ResponseModel.fromJson(data),
        'Failed to load tips',
      );
    } catch (e) {
      _logError('Error occurred while fetching service provider tips', e);
      return null;
    }
  }

  Future<TipsResponse?> fetchTipperTips() async {
    final String? accessToken = await _tokenStorage.getToken();
    final headers = _buildHeaders(accessToken);

    try {
      final response = await http.get(
        Uri.parse('$_baseUrl/api/tip-management/tipper?limit=1000'),
        headers: headers,
      );

      return _handleResponse<TipsResponse>(
        response,
        (data) => TipsResponse.fromJson(data),
        'Failed to load tipper tips',
      );
    } catch (e) {
      _logError('Error occurred while fetching tipper tips', e);
      return null;
    }
  }

  /// Builds the headers for HTTP requests.
  Map<String, String> _buildHeaders(String? accessToken) {
    return {
      'Authorization': 'Bearer $accessToken',
      'Content-Type': 'application/json',
    };
  }

  Future<T?> _handleResponse<T>(
    http.Response response,
    T Function(Map<String, dynamic>) fromJson,
    String errorMessage,
  ) async {
    if (response.statusCode == 200) {
      final Map<String, dynamic> data = json.decode(response.body);
      return fromJson(data);
    } else {
      _logError(errorMessage, response.reasonPhrase);
      return null;
    }
  }

  Future<BalanceResponse?> fetchBalance() async {
    final String? accessToken = await _tokenStorage.getToken();
    final headers = {
      'Authorization': 'Bearer $accessToken',
    };

    final response = await http.get(
      Uri.parse('$_baseUrl/api/invoices/balance'),
      headers: headers,
    );

    if (response.statusCode == 200) {
      final Map<String, dynamic> jsonResponse = jsonDecode(response.body);
      return BalanceResponse.fromJson(jsonResponse);
    } else {
      // Handle errors appropriately
      print('Failed to load balance: ${response.reasonPhrase}');
      return null;
    }
  }

  Future<dynamic> createInvoice({
    required String userId,
    required String paymentMethod,
    required int totalAmount,
    required bool status,
  }) async {
    final String? accessToken = await _tokenStorage.getToken();
    final headers = {
      'Authorization': 'Bearer $accessToken',
      'Content-Type': 'application/json',
    };

    final response = await http.post(
      Uri.parse('$_baseUrl/api/invoices/'),
      headers: headers,
      body: jsonEncode({
        'UserID': userId,
        'PaymentMethod': "paymentMethod456",
        'TotalAmount': totalAmount,
        'Status': true,
        "Currency": "AED"
      }),
    );
    if (response.statusCode == 201) {
      final responseData = json.decode(response.body);
      return InvoiceResponse.fromJson(responseData);
    } else {
      var errorData = response;
      final Map<String, dynamic> jsonError = jsonDecode(errorData.body);
      return ErrorBalanceResponse.fromJson(jsonError);
    }
  }

  /// Logs errors based on the debug mode.
  void _logError(String message, dynamic error) {
    if (kDebugMode) {
      print('$message: $error');
    }
  }
}
