import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:tipapp/endpoints.dart';
import 'package:tipapp/models/home/review/review_send.dart';
import 'package:tipapp/models/home/tipHistory/tip_history_tp_model.dart';
import 'package:tipapp/services/access_token/access_token.dart';

class TipService {
  final String _baseUrl = EndPoints.baseUrl;
  final TokenStorage _tokenStorage = TokenStorage();

  // Function to fetch tips
  Future<TipsResponse> fetchTips() async {
    final String? accessToken = await _tokenStorage.getToken();

    var headers = {
      'Authorization': 'Bearer $accessToken',
    };

    final response = await http.get(
        Uri.parse('$_baseUrl/api/tip-management/tipper?limit=1000'),
        headers: headers);

    if (response.statusCode == 200) {
      final Map<String, dynamic> jsonResponse = jsonDecode(response.body);
      return TipsResponse.fromJson(jsonResponse);
    } else {
      throw Exception('Failed to load tips');
    }
  }

  // Function to fetch tips send
  Future<Tip?> fetchTipsSend(int id, String comment) async {
    final String? accessToken = await _tokenStorage.getToken();
    if (accessToken == null) {
      throw Exception('No access token available');
    }

    var headers = {
      'Authorization': 'Bearer $accessToken',
      'Content-Type': 'application/json'
    };

    try {
      final response = await http.patch(
        Uri.parse('$_baseUrl/api/tip-management/$id/add-comment'),
        headers: headers,
        body: jsonEncode({'comment': comment}),
      );
      if (response.statusCode == 200) {
        var jsonResponse = json.decode(response.body);
        if (jsonResponse['data'] != null) {
          return Tip.fromJson(jsonResponse['data']);
        } else {
          return null;
        }
      } else {
        throw Exception('Failed to update tip: ${response.statusCode}');
      }
    } catch (e , stackTrace) {
      rethrow;
    }
  }
}
