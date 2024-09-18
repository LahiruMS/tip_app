import 'package:flutter/material.dart';
import 'package:tipapp/widgets/home/icon_navigation.dart';

class IconMainNavigationWidget extends StatelessWidget {
  final IconData icon;
  final String label;
  final Widget page;

  const IconMainNavigationWidget({
    super.key,
    required this.icon,
    required this.label,
    required this.page,
  });

  void _navigateTo(BuildContext context, Widget page) {
    Navigator.push(context, MaterialPageRoute(builder: (context) => page));
  }

  @override
  Widget build(BuildContext context) {
    final mediaQuery = MediaQuery.of(context);
    final screenWidth = mediaQuery.size.width;

    return Padding(
      padding: EdgeInsets.all(screenWidth * 0.02),
      child: IconNavigationWidget(
        icon: icon,
        label: label,
        onTap: () => _navigateTo(context, page),
      ),
    );
  }
}
