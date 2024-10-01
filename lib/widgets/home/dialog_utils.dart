import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tipapp/services/access_token/access_token.dart';
import 'package:tipapp/views/home/home.dart';
import 'package:tipapp/views/home/switchAccount/switch_up.dart';
import 'package:tipapp/widgets/errorBarSnack/notification_pop.dart';
import 'package:tipapp/widgets/switchAccount/card_popup_content.dart';
import 'package:tipapp/widgets/switchAccount/dialog_button.dart';
import 'package:tipapp/widgets/switchAccount/sign_card_popup.dart';

void showRolePopup(BuildContext context, String role, String roleTag) {
  if (roleTag == 'both') {
    _showCardPopup(context, role);
  } else {
    if (role == 'tp') {
      _showCardPopupSingle(context, 'tp');
    } else if (role == 'sp') {
      _showCardPopupSingle(context, 'sp');
    }
  }
}

// role is both
void _showCardPopup(BuildContext context, String currentRole) {
  final screenWidth = MediaQuery.of(context).size.width;

  // Calculate height based on screen width
  double? cardHeight;

  if (screenWidth > 500) {
    cardHeight = 260;
  } else if (screenWidth > 500 && screenWidth <= 600) {
    cardHeight = 260;
  } else if (screenWidth > 390 && screenWidth <= 400) {
    cardHeight = 260;
  } else {
    cardHeight = null;
  }

  showModalBottomSheet(
    context: context,
    backgroundColor: Colors.transparent,
    isScrollControlled: true,
    builder: (BuildContext context) {
      return SizedBox(
        height: cardHeight, // Use calculated height here
        child: CardPopupContent(
          context: context,
          isServiceProvider: currentRole == 'sp',
          onServiceProviderPressed: () {
            Navigator.pop(context);
            _showRoleSwitchPopup(context, 'sp');
          },
          onTipperPressed: () {
            Navigator.pop(context);
            _showRoleSwitchPopup(context, 'tp');
          },
        ),
      );
    },
  );
}

void _showRoleSwitchPopup(BuildContext context, String switchToRole) {
  showDialog(
    context: context,
    builder: (BuildContext context) {
      return _buildRoleSwitchPopup(context, switchToRole);
    },
  );
}

AlertDialog _buildRoleSwitchPopup(BuildContext context, String switchToRole) {
  String switchTo = switchToRole == 'tp' ? 'Tipper' : 'Service Provider';
  final TokenStorage _cacheService = TokenStorage();

  return AlertDialog(
    backgroundColor: Colors.white,
    content: Container(
      width: double.infinity,
      constraints: const BoxConstraints(maxWidth: 300),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          Image.asset(
            'lib/utils/home/popup.png',
            height: 100,
            width: 100,
          ),
          const SizedBox(height: 16),
          Text(
            'Do you really want to switch to $switchTo?',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 16, // font-size: 20px;
              color: Colors.black
                  .withOpacity(0.5), // color: #000 with 0.5 opacity;
              fontWeight: FontWeight.w800, // font-weight: 600;
              fontStyle: FontStyle.normal, // font-style: normal;
            ),
          ),
        ],
      ),
    ),
    actions: <Widget>[
      Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            DialogButton(
              context: context,
              label: 'Yes',
              backgroundColor: Colors.black,
              textColor: Colors.white,
              onPressed: () async {
                await _cacheService.saveRoleTag(switchToRole);
                Navigator.of(context).pop();
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(
                    builder: (context) => HomePage(
                      userType: switchToRole,
                      loginBoth: 'both',
                    ),
                  ),
                );
              },
            ),
            DialogButton(
              context: context,
              label: 'No',
              backgroundColor: Colors.white,
              textColor: Colors.black,
              onPressed: () {
                Navigator.of(context).pop();
              },
              isOutline: true,
            ),
          ],
        ),
      ),
    ],
  );
}

// role is sp or tp
void _showCardPopupSingle(BuildContext context, String currentRole) {
  final screenWidth = MediaQuery.of(context).size.width;

  // Calculate height based on screen width
  double? cardHeight;

  if (screenWidth > 500) {
    cardHeight = 260;
  } else if (screenWidth > 390 && screenWidth <= 500) {
    cardHeight = 260;
  } else {
    cardHeight = null; // Automatically fits based on content height if null
  }

  showModalBottomSheet(
    context: context,
    backgroundColor: Colors.transparent,
    isScrollControlled: true,
    builder: (BuildContext context) {
      return SizedBox(
        height: cardHeight, // Use calculated height here
        child: CardPopupSignInContent(
          context: context,
          isServiceProvider: currentRole == 'sp',
          onServiceProviderPressed: () {
            if (currentRole == 'sp') {
              // Show a message saying "Already signed in"
              Navigator.pop(context); // Close the bottom sheet
              ToastNotification.showErrorToast(
                  context, "You are already signed In");
            } else {
              // Switch role to tipper
              Navigator.pop(context);
              _showRoleSwitchSinglePopup(context, 'sp');
            }
          },
          onTipperPressed: () {
            if (currentRole == 'tp') {
              // Show a message saying "Already signed in"
              Navigator.pop(context); // Close the bottom sheet
              ToastNotification.showErrorToast(
                  context, "You are already signed In");
            } else {
              // Switch role to tipper
              Navigator.pop(context);
              _showRoleSwitchSinglePopup(context, 'tp');
            }
          },
        ),
      );
    },
  );
}

void _showRoleSwitchSinglePopup(BuildContext context, String switchToRole) {
  showDialog(
    context: context,
    builder: (BuildContext context) {
      return _buildRoleSwitchSinglePopup(context, switchToRole);
    },
  );
}

AlertDialog _buildRoleSwitchSinglePopup(
    BuildContext context, String switchToRole) {
  String switchTo = switchToRole == 'tp' ? 'Tipper' : 'Service Provider';

  return AlertDialog(
    backgroundColor: const Color(0xFFF8F7FF),
    content: Container(
      width: double.infinity,
      constraints: const BoxConstraints(maxWidth: 300),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          Image.asset(
            'lib/utils/home/popup.png',
            height: 100,
            width: 100,
          ),
          const SizedBox(height: 16),
          Text(
            'Do you really want to sign in as a $switchTo?',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 20, // font-size: 20px;
              color: Colors.black
                  .withOpacity(0.5), // color: #000 with 0.5 opacity;
              // fontFamily: 'Poppins', // font-family: Poppins;
              fontWeight: FontWeight.w600, // font-weight: 600;
              fontStyle: FontStyle.normal, // font-style: normal;
              // line-height: normal (default in Flutter);
            ),
          ),
        ],
      ),
    ),
    actions: <Widget>[
      Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            DialogButton(
              context: context,
              label: 'Yes',
              backgroundColor: Colors.black,
              textColor: Colors.white,
              onPressed: () async {
                // Navigator.of(context).pop();
                final userViewModel =
                    Provider.of<UserViewModel>(context, listen: false);
                await userViewModel.updateUserRole("both").then((_) {
                  if (userViewModel.userDetails != null) {
                    // if (mounted) { // Check if still mounted
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => HomePage(
                          userType: switchToRole,
                          loginBoth: 'both',
                        ),
                      ),
                    );
                    ToastNotification.showSuccessToast(
                      context,
                      "Successfully Registered as a $switchTo",
                    );
                    // }
                  } else {
                    // if (mounted) { // Check if still mounted
                    ToastNotification.showErrorToast(
                      context,
                      "Sign-In Failed",
                    );
                    // }
                  }
                });
              },
            ),
            const SizedBox(height: 8),
            DialogButton(
              context: context,
              label: 'No',
              backgroundColor: Colors.white,
              textColor: Colors.black,
              onPressed: () {
                Navigator.of(context).pop();
              },
              isOutline: true,
            ),
          ],
        ),
      ),
    ],
  );
}
