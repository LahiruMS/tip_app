import 'package:flutter/material.dart';
import 'package:tipapp/models/home/qr/tip_review_model.dart';
import 'package:tipapp/models/register/user.dart';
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

  ErrorResponse? _authErrorResponse;
  ErrorResponse? get authErrorResponse => _authErrorResponse;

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
      // const String keyCloakID = "600db5ae-f6b2-43a1-b576-52377ab41433";
      user = await _userService.fetchUserDetails(keyCloakID);
      _errorMessage = null;
      if (user is ErrorResponse) {
        _authErrorResponse = user as ErrorResponse;
        _errorMessage = null;
      }
    } catch (e) {
      final c = e.toString();
      _errorMessage = 'An error occurred: $c';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> createTip(
      {required double totalAmount,
      required int totalRating,
      required String totalComment}) async {
    _setLoading(true);
    try {
      final keyCloakID = qrData;
      final usersId = await _tokenStorage.getKeyCloakID();
      // final keyCloakID = "600db5ae-f6b2-43a1-b576-52377ab41433";
      if (usersId != null) {
        final response = await _userService.createTip(
          tipperID: usersId,
          serviceProviderID: keyCloakID,
          tipDate: DateTime.now().toUtc().toIso8601String(),
          rating: totalRating,
          comment: totalComment,
          amount: totalAmount,
        );
        if (response['success']) {
          _createdTip = response['data'];
          _errorMessage = null;
        } else {
          _errorMessage = response['message'];
          _setError(response['error']);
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
