import 'package:flutter/material.dart';
import 'package:tipapp/config/themes/themes.dart';
import 'package:tipapp/routes/routes.dart';
import 'package:tipapp/utils/utils.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String? title;
  final bool hideSettings;
  final VoidCallback? onBackPress;
  final Widget? actionTextWidget;
  final Widget? leading;
  final Color? backgroundColor;
  late final double height;

  CustomAppBar({
    super.key,
    this.title,
    this.onBackPress,
    this.hideSettings = false,
    this.actionTextWidget,
    this.backgroundColor = AppColors.background,
    this.leading,
  }) {
    height = isSmallScreen ? 75 : 94;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      decoration: BoxDecoration(
        color: backgroundColor,
      ),
      child: Container(
        margin: EdgeInsets.only(top: isSmallScreen ? 22 : 40),
        padding: const EdgeInsets.symmetric(horizontal: 17),
        child: Stack(
          alignment: Alignment.center,
          children: [
            Row(
              children: [
                if (onBackPress != null)
                  GestureDetector(
                    onTap: onBackPress!,
                    child: const Icon(Icons.arrow_back_ios, color: AppColors.primary),
                  ),
                if (leading != null) leading!,
                const Spacer(),
                if (!hideSettings)
                  GestureDetector(
                      onTap: () => Navigator.pushNamed(context, Routes.settings),
                      child: const Icon(
                        Icons.settings,
                        color: AppColors.primary,
                        size: 27,
                      )),
                if (actionTextWidget != null) actionTextWidget!
              ],
            )
          ],
        ),
      ),
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(height);
}
