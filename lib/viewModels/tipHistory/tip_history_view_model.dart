import 'package:flutter/material.dart';
import 'package:tipapp/models/home/tipBalance/error.dart';
import 'package:tipapp/models/home/tipBalance/tip_balance_model.dart';
import 'package:tipapp/models/home/tipHistory/tip_history_tp_model.dart';
import 'package:tipapp/models/home/tipHistory/tip_history_sp_model.dart';
import 'package:tipapp/models/home/tipHistory/view_balance_model.dart';
import 'package:tipapp/models/register/user.dart';
import 'package:tipapp/services/access_token/access_token.dart';
import 'package:tipapp/services/home/tipHistory/auth_service.dart';

class TipViewModel extends ChangeNotifier {
  final TipService _tipService = TipService();
  final TokenStorage _tokenStorage = TokenStorage();

  List<Tip>? _tips;
  List<TipItem>? _tipper;
  String? _errorMessage;
  bool _isLoading = false;
  bool _isLoadingTips = false; // Separate loading state for tips
  String? _userRole;
  String? _userRoleTagBoth;
  BalanceResponse? _balanceResponse;
  InvoiceResponse? _invoiceResponse;

  List<Tip>? get tips => _tips;
  List<TipItem>? get tipper => _tipper;
  String? get errorMessage => _errorMessage;
  bool get isLoading => _isLoading;
  bool get isLoadingTips => _isLoadingTips; // Expose loading state for tips
  String? get userRole => _userRole;
  String? get userRoleTagBoth => _userRoleTagBoth;
  BalanceResponse? get balanceResponse => _balanceResponse;
  InvoiceResponse? get invoiceResponse => _invoiceResponse;

  ErrorBalanceResponse? _withdrawBalance;
  ErrorBalanceResponse? get withdrawBalance => _withdrawBalance;

  /// Loads tips based on the user role. Fetches data from the API
  /// according to the user's role and updates the state.
Future<void> loadTipsBasedOnRole() async {
  _setLoadingTips(true); // Set loading state for tips
  try {
    await loadMain();
    
    // Check if user role exists
    if (_userRole == null) {
      _setError('User role not found.');
      return;
    }
    
    // Clear previous data before loading new data
    _clearData();
    
    // Ensure tips are null before fetching them
    if (_tips == null && _tipper == null) {
      switch (_userRole) {
        case 'both':
          // Handle the case when the user has both roles
          if (_userRoleTagBoth == 'sp') {
            await _fetchTips(); // Fetch service provider tips
          } else if (_userRoleTagBoth == 'tp') {
            await _fetchTipperTips(); // Fetch tipper tips
          } else {
            _setError('Invalid role tag for user with both roles.');
          }
          break;
          
        case 'sp':
          // Handle service provider role
          await _fetchTips(); // Fetch service provider tips
          break;
          
        case 'tp':
          // Handle tipper role
          await _fetchTipperTips(); // Fetch tipper tips
          break;
          
        default:
          // Handle invalid roles
          _setError('Invalid user role.');
          break;
      }
    }
  } catch (e) {
    _setError('Error occurred: $e'); // Set error message
  } finally {
    _setLoadingTips(false); // Reset loading state for tips
  }
}


  /// Loads the main user information such as user role and role tag.
  Future<void> loadMain() async {
    _setLoading(true);
    try {
      _userRole = await _tokenStorage.getUserRole();
      _userRoleTagBoth = await _tokenStorage.getRoleTag();

      if (_userRole == null) {
        _setError('User role could not be loaded.');
      }
    } catch (e) {
      _setError('Error fetching user information: $e');
    } finally {
      _setLoading(false);
    }
  }

  /// Clears any previous data to prevent showing stale data.
  void _clearData() {
    _tips = null;
    _tipper = null;
    _errorMessage = null;
    notifyListeners();
  }

  /// Fetches tips for service providers.
  Future<void> _fetchTips() async {
    try {
      final response = await _tipService.fetchTips();
      _tips = response?.items;
      if (response == null) {
        _setError('Failed to load tips.');
      }
    } catch (e) {
      _setError('Error occurred: $e');
    }
  }

  /// Fetches tips for tippers.
  Future<void> _fetchTipperTips() async {
    try {
      final response = await _tipService.fetchTipperTips();
      _tipper = response?.data?.items;
      if (response == null) {
        _setError('Failed to load tipper tips.');
      }
    } catch (e) {
      _setError('Error occurred: $e');
    }
  }

  /// Fetches the balance information from the API.
  Future<void> fetchBalance() async {
    _setLoading(true);
    try {
      final response = await _tipService.fetchBalance();
      _balanceResponse = response;
      if (_balanceResponse == null) {
        _setError('Failed to load balance.');
      }
    } catch (e) {
      _setError('An error occurred: $e');
    } finally {
      _setLoading(false);
    }
  }

  /// Creates an invoice by calling the API.
  Future<void> createInvoice({required int totalAmount}) async {
    _setLoading(true);
    try {
      final usersId = await _tokenStorage.getKeyCloakID();
      if (usersId != null) {
        final response = await _tipService.createInvoice(
          userId: usersId,
          paymentMethod: "paymentMethod456",
          totalAmount: totalAmount,
          status: true,
        );

        if (response is InvoiceResponse) {
          _invoiceResponse = response;
        } else if (response is ErrorBalanceResponse) {
          _withdrawBalance = response;
          // _setError('Failed to create invoice');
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

  /// Sets the loading state and notifies listeners.
  void _setLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }

  /// Sets the loading state specifically for tips and notifies listeners.
  void _setLoadingTips(bool value) {
    _isLoadingTips = value;
    notifyListeners();
  }

  /// Sets an error message and notifies listeners.
  void _setError(String? message) {
    _errorMessage = message;
    notifyListeners();
  }
}
