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
      final RegExp rcoidRegExp = RegExp(
          r"^[0-9a-fA-F]{8}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{12}$");
      String? keyCloakID;
      if (rcoidRegExp.hasMatch(qrData!)) {
        // If qrData is a valid UUID, use it directly
        // const String keyCloakID = "600db5ae-f6b2-43a1-b576-52377ab41433";
        keyCloakID = qrData;
      } else {
        // If qrData is a URL, extract the last part (UUID) from the URL
        keyCloakID = qrData!.split('/').last;
      }
      user = await _userService.fetchUserDetails(keyCloakID);
      _errorMessage = null;
      if (user is ErrorResponse) {
        _authErrorResponse = user as ErrorResponse;
        _errorMessage = null;
      }
    } catch (e) {
      _errorMessage =
          e is Exception ? e.toString().replaceFirst('Exception: ', '') : '';
    } finally {
      _isLoading = false;
      _errorMessage == null;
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
