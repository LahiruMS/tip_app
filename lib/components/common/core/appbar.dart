import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:tipapp/config/themes/themes.dart';
import 'package:tipapp/routes/routes.dart';
import 'package:tipapp/utils/utils.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String? title;
  final bool hideSettings;
  final bool hideLibrary;
  final bool hideTitle;
  final bool drawer;
  final VoidCallback? onBackPress;
  late final double height;
  final double? scrollOffset;
  final Widget? actionTextWidget;
  final Widget? leading;
  final Color? backgroundColor;

  CustomAppBar({
    super.key,
    this.title,
    this.onBackPress,
    this.hideSettings = false,
    this.hideLibrary = false,
    this.hideTitle = false,
    this.drawer = false,
    this.scrollOffset,
    this.actionTextWidget,
    this.backgroundColor,
    this.leading,
  }) {
    height = isSmallScreen ? 75 : 94;
  }

  @override
  Widget build(BuildContext context) {
    double offsetFactor = scrollOffset != null ? (scrollOffset! / 150).clamp(0, 1) : 1;
    return Container(
      height: height,
      decoration: BoxDecoration(
        color: backgroundColor,
        gradient: backgroundColor == null
            ? LinearGradient(
                colors: [
                  AppColors.grayUltraDark.withOpacity(offsetFactor),
                  AppColors.secondary.withOpacity(offsetFactor),
                ],
                begin: Alignment.centerLeft,
                end: Alignment.centerRight,
                stops: const [0.4, 1.0],
              )
            : null,
      ),
      child: Container(
        margin: EdgeInsets.only(top: isSmallScreen ? 22 : 40),
        padding: const EdgeInsets.symmetric(horizontal: 17),
        child: Stack(
          alignment: Alignment.center,
          children: [
            if (!hideTitle)
              Transform.translate(
                offset: Offset(0, scrollOffset != null ? offsetFactor * -80 : 0),
                child: Center(
                  child: title == null
                      ? Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Row(
                              children: [
                                Text("A", style: Theme.of(context).textTheme.subHeadlineSBWhite),
                                Padding(
                                  padding: const EdgeInsets.only(left: 3, right: 3, bottom: 2),
                                  child: Text("|", style: Theme.of(context).textTheme.subHeadlineSBWhite),
                                ),
                                Text("B", style: Theme.of(context).textTheme.subHeadlineSBWhite),
                                Padding(
                                  padding: const EdgeInsets.only(left: 3, right: 3, bottom: 2),
                                  child: Text("|", style: Theme.of(context).textTheme.subHeadlineSBWhite),
                                ),
                                Text("C", style: Theme.of(context).textTheme.subHeadlineSBWhite),
                              ],
                            ),
                            const SizedBox(width: 8),
                            Text(AppLocalizations.of(context)!.network.toUpperCase(), style: Theme.of(context).textTheme.subHeadlineThinWhite),
                          ],
                        )
                      : SizedBox(
                          width: MediaQuery.of(context).size.width * (!hideSettings ? 0.6 : 0.7),
                          child: Center(child: Text(title!.toUpperCase(), style: Theme.of(context).textTheme.bodySBWhite, maxLines: 1, overflow: TextOverflow.ellipsis)),
                        ),
                ),
              ),
            Row(
              children: [
                if (onBackPress != null)
                  GestureDetector(
                    onTap: onBackPress!,
                    child: const Icon(Icons.arrow_back_ios, color: Colors.white),
                  ),
                if (leading != null) leading!,
                if (drawer)
                  IconButton(
                    icon: const Icon(
                      Icons.menu,
                      color: Colors.white,
                      size: 27,
                    ),
                    onPressed: () => Scaffold.of(context).openDrawer(),
                  ),
                const Spacer(),
                if (!hideSettings)
                  GestureDetector(
                    onTap: () => Navigator.pushNamed(context, Routes.settings),
                    child: SvgPicture.asset("assets/icons/settings_outline.svg", colorFilter: const ColorFilter.mode(Colors.white, BlendMode.srcIn)),
                  ),
                // if (!hideLibrary)
                //   Row(
                //     children: [
                //       const SizedBox(width: 17),
                //       GestureDetector(
                //         onTap: () => Navigator.pushNamed(context, Routes.myLibrary),
                //         child: SvgPicture.asset(
                //           "assets/icons/playlist_outline.svg",
                //           width: 20,
                //           height: 20,
                //           colorFilter: const ColorFilter.mode(
                //             Colors.white,
                //             BlendMode.srcIn,
                //           ),
                //         ),
                //       ),
                //     ],
                //   ),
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
