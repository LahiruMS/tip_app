import 'package:flutter/material.dart';
import 'package:tipapp/widgets/home/icon_navigation.dart';

class IconMainNavigationWidget extends StatelessWidget {
  final String svgPath;
  final String label;
  final Widget page;
  final VoidCallback? onTap;

  const IconMainNavigationWidget({
    super.key,
    required this.svgPath,
    required this.label,
    required this.page,
    this.onTap,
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
        svgPath: svgPath,
        label: label,
        onTap: () {
          _navigateTo(context, page);
          if (onTap != null) {
            onTap!();
          }
        },
      ),
    );
  }
}
