import 'package:flutter/material.dart';

class CardPopupSignInContent extends StatelessWidget {
  final BuildContext context;
  final bool isServiceProvider; // true if the current role is Service Provider
  final VoidCallback
      onServiceProviderPressed; // Callback for Service Provider button
  final VoidCallback onTipperPressed; // Callback for Tipper button

  const CardPopupSignInContent({
    required this.context,
    required this.isServiceProvider,
    required this.onServiceProviderPressed,
    required this.onTipperPressed,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
      child: Container(
        height: MediaQuery.of(context).size.height * 0.3,
        padding: const EdgeInsets.all(16.0),
        color: Colors.white,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const Text(
              'Switch Accounts',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w800,
              ),
            ),
            const SizedBox(height: 20),
            // Button for Tipper role
            _buildAccountSwitchButton(
              context,
              isServiceProvider
                  ? 'Sign in as a Tipper' // Show when current role is Service Provider
                  : 'Tipper', // Show when current role is Tipper
              !isServiceProvider, // Active if current role is Tipper
              !isServiceProvider
                  ? Colors.black
                  : Colors.white, // Black background for active
              !isServiceProvider
                  ? Colors.white
                  : Colors.black, // White text for active
              onTipperPressed,
            ),
            const SizedBox(height: 20),
            // Button for Service Provider role
            _buildAccountSwitchButton(
              context,
              isServiceProvider
                  ? 'Service Provider' // Show when current role is Tipper
                  : 'Sign in as a Service Provider', // Show when current role is Service Provider
              isServiceProvider, // Active if current role is Service Provider
              isServiceProvider
                  ? Colors.black
                  : Colors.white, // Black background for active
              isServiceProvider
                  ? Colors.white
                  : Colors.black, // White text for active
              onServiceProviderPressed,
            ),
          ],
        ),
      ),
    );
  }

  ElevatedButton _buildAccountSwitchButton(
    BuildContext context,
    String label,
    bool isActive,
    Color backgroundColor,
    Color textColor,
    VoidCallback onPressed,
  ) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        foregroundColor: textColor,
        backgroundColor: backgroundColor,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side: const BorderSide(
            color: Colors.transparent,
          ),
        ),
        elevation: 0,
        minimumSize: const Size(double.infinity, 80),
      ),
      onPressed: onPressed,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: 18,
              color: textColor,
            ),
          ),
          if (isActive)
            const Icon(
              Icons.check_circle,
              color: Colors.white, // White icon for active button
            ),
        ],
      ),
    );
  }
}
