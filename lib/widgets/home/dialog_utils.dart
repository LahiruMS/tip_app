import 'package:flutter/material.dart';
import 'package:tipapp/views/home/home.dart';
import 'package:tipapp/widgets/switchAccount/card_popup_content.dart';
import 'package:tipapp/widgets/switchAccount/dialog_button.dart';

void showRolePopup(BuildContext context, String role, String roleTag) {
  if (roleTag == 'both') {
    _showCardPopup(context, role);
  } else {
    String message = role == 'tp'
        ? 'You have registered as a Tipper.'
        : 'You have registered as a Service Provider.';

    showDialog(
      context: context,
      builder: (BuildContext context) {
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
                  message,
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontSize: 18),
                ),
              ],
            ),
          ),
          actions: <Widget>[
            Center(
              child: DialogButton(
                context: context,
                label: 'OK',
                backgroundColor: Colors.black,
                textColor: Colors.white,
                onPressed: () {
                  Navigator.of(context).pop();
                },
              ),
            ),
          ],
        );
      },
    );
  }
}

void _showCardPopup(BuildContext context, String currentRole) {
  final screenWidth = MediaQuery.of(context).size.width;

  // Calculate height based on screen width
  double? cardHeight;

  if (screenWidth > 500) {
    cardHeight = 260;
  } else if (screenWidth > 500 && screenWidth <= 600) {
    cardHeight = 260;
  } else {
    cardHeight = null;
  }

  showModalBottomSheet(
    context: context,
    backgroundColor: Colors.transparent,
    isScrollControlled: true,
    builder: (BuildContext context) {
      return Container(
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
            'Do you really want to switch to $switchTo?',
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 18),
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
              onPressed: () {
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
