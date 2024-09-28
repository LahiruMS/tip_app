import 'package:flutter/material.dart';

class CardPopupContent extends StatelessWidget {
  final BuildContext context;
  final bool isServiceProvider;
  final VoidCallback onServiceProviderPressed;
  final VoidCallback onTipperPressed;

  const CardPopupContent({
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
            if (isServiceProvider)
              _buildAccountSwitchButton(
                context,
                'Service Provider',
                isServiceProvider,
                Colors.black,
                Colors.white,
                onServiceProviderPressed,
              ),
            if (!isServiceProvider)
              _buildAccountSwitchButton(
                context,
                'Tipper',
                !isServiceProvider,
                Colors.black,
                Colors.white,
                onTipperPressed,
              ),
            const SizedBox(height: 20),
            if (!isServiceProvider)
              _buildAccountSwitchButton(
                context,
                'Service Provider',
                isServiceProvider,
                Colors.white,
                Colors.black,
                onServiceProviderPressed,
              ),
            if (isServiceProvider)
              _buildAccountSwitchButton(
                context,
                'Tipper',
                !isServiceProvider,
                Colors.white,
                Colors.black,
                onTipperPressed,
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
            color: Colors.black,
          ),
        ),
        elevation: 0,
        minimumSize: const Size(double.infinity, 60),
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
              color: Colors.white,
            ),
        ],
      ),
    );
  }
}
