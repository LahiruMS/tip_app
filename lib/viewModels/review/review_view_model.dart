import 'package:flutter/material.dart';
import 'package:tipapp/models/home/review/review_send.dart';
import 'package:tipapp/models/home/tipHistory/tip_history_tp_model.dart';
import 'package:tipapp/services/home/review/auth_service.dart';

class TipReviewModel extends ChangeNotifier {
  final TipService _tipService = TipService();
  List<TipItem> _tips = [];
  bool _isLoading = false;
  String? _errorMessage;
  late Tip _currentTip;

  List<TipItem> get tips => _tips;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  Tip get currentTip => _currentTip;

  Future<void> fetchTips() async {
    _clearData();
    _setLoading(true);
    try {
      TipsResponse response = await _tipService.fetchTips();
      _tips = response.data!.items;
      _setLoading(false);
    } catch (e) {
      _errorMessage = e.toString();
      _setLoading(false);
    }
    notifyListeners();
  }

  void _clearData() {
    _tips = [];
    _errorMessage = null;
    notifyListeners();
  }

  void _setLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }

  void clearErrorMessage() {
    _errorMessage = null;
    notifyListeners();
  }

  Future<void> updateTipSend(int id, String comment) async {
    try {
      // Ensure that the API call is awaited and that the result is properly handled
      Tip updatedTips = await _tipService.fetchTipsSend(id, comment);
      _currentTip = updatedTips;
      _setLoading(false);
    } catch (e) {
      _errorMessage = e.toString();
      _setLoading(false);
      print('Error updating tip: $e');
    }

    // Notify listeners of any changes if needed
    notifyListeners();
  }
}
