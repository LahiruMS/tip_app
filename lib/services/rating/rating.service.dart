import 'package:tipapp/services/core/api.service.dart';
import 'package:tipapp/services/rating/model/rating_summary.dart';

export "model/rating_summary.dart";
export "model/rating_distribution.dart";

class RatingService {
  static Future<RatingSummary> getRatingSummary({int page = 0, int limit = 1}) async {
    final response = await http.get("/tip-management/ratings-summary?page=$page&limit=$limit", headers: {
      "page": page.toString(),
      "limit": limit.toString(),
    });
    return RatingSummary.fromJson(response["data"]);
  }
}
