import 'package:flutter/material.dart';
import 'package:tipapp/models/home/qr/tip_review_model.dart';
import 'package:tipapp/services/access_token/access_token.dart';
import 'package:tipapp/services/qr/auth_service.dart';
import '../../models/home/myProfile/my_profile.dart';

class QRServiceViewModel extends ChangeNotifier {
  String? qrData;
  User? user;
  String? _errorMessage;
  bool _isLoading = false;

  TipModel? _createdTip;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  TipModel? get createdTip => _createdTip;
  final TokenStorage _tokenStorage = TokenStorage();
  final UserService _userService = UserService();

  QRServiceViewModel(TokenStorage tokenStorage);

  Future<void> loadQRCodeData() async {
    qrData = await _tokenStorage.getKeyCloakID();
    notifyListeners();
  }

  Future<void> loadUserDetails() async {
    _isLoading = true;
    notifyListeners();

    try {
      final String? keyCloakID = qrData;
      // const String keyCloakID = "7351a2fd-5dd8-411b-a156-4a2ec5f9014d";
      user = await _userService.fetchUserDetails(keyCloakID);
      _errorMessage = null;
    } catch (e) {
      _errorMessage = 'Failed to load user details.';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> createTip(
      {required int totalAmount,
      required int totalRating,
      required String totalComment}) async {
    _setLoading(true);
    try {
      final usersId = await _tokenStorage.getKeyCloakID();
      final keyCloakID = qrData;
      // final keyCloakID = "7351a2fd-5dd8-411b-a156-4a2ec5f9014d";
      if (usersId != null) {
        final response = await _userService.createTip(
          tipperID: usersId,
          serviceProviderID: keyCloakID,
          tipDate: DateTime.now().toUtc().toIso8601String(),
          rating: totalRating,
          comment: totalComment,
          amount: totalAmount,
        );

        if (response != null) {
          _createdTip = response;
        } else {
          _setError('Failed to create invoice');
        }
      } else {
        _setError('User ID not found');
      }
    } catch (e) {
      _setError('An error occurred: $e');
    } finally {
      _setLoading(false);
    }
  }

  void _setLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }

  void _setError(String? message) {
    _errorMessage = message;
    notifyListeners();
  }
}
