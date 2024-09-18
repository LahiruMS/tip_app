import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:tipapp/endpoints.dart';
import 'package:tipapp/models/home/review/rating_summary_model.dart';
import 'package:tipapp/services/access_token/access_token.dart';

class RatingSummaryService {
  final String _baseUrl = EndPoints.baseUrl;
  final TokenStorage _tokenStorage = TokenStorage();

  Future<RatingSummary?> fetchRatingSummary() async {
    final String? accessToken = await _tokenStorage.getToken();
    try {
      var headers = {
        'page': '0',
        'limit': '1',
        'Authorization': 'Bearer $accessToken',
      };

      final response = await http.get(
          Uri.parse('$_baseUrl/api/tip-management/ratings-summary'),
          headers: headers);

      if (response.statusCode == 200) {
        final Map<String, dynamic> jsonResponse = json.decode(response.body);
        return RatingSummary.fromJson(jsonResponse['data']);
      } else {
        print('Failed to load rating summary: ${response.reasonPhrase}');
        return null;
      }
    } catch (e) {
      print('Error: $e');
      return null;
    }
  }
}
