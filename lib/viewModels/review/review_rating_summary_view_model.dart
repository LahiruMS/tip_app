import 'package:flutter/foundation.dart';
import 'package:tipapp/models/home/review/rating_summary_model.dart';
import 'package:tipapp/services/home/review/auth_review_summary_all.dart';

class RatingSummaryViewModel extends ChangeNotifier {
  final RatingSummaryService _ratingSummaryService = RatingSummaryService();
  RatingSummary? ratingSummary;
  bool isLoading = true;

  RatingSummaryViewModel() {
    fetchRatingSummary();
  }

  Future<void> fetchRatingSummary() async {
    isLoading = true;
    notifyListeners();

    ratingSummary = await _ratingSummaryService.fetchRatingSummary();

    isLoading = false;
    notifyListeners();
  }
}
