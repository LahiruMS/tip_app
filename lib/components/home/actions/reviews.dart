import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:tipapp/routes/routes.dart';
import 'package:tipapp/utils/size.dart';

class ReviewAction extends StatelessWidget {
  const ReviewAction({super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.of(context).pushNamed(Routes.reviews);
      },
      child: ConstrainedBox(
        constraints: const BoxConstraints(minHeight: 68),
        child: Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(8),
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withOpacity(0.25),
                  spreadRadius: 1,
                  blurRadius: 5,
                  offset: const Offset(0, 3),
                ),
              ],
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SvgPicture.asset(
                  "assets/images/svg/reviews.svg",
                  width: 24 / responsiveScaleFactor,
                  height: 24 / responsiveScaleFactor,
                ),
                const SizedBox(width: 12),
                Text(
                  AppLocalizations.of(context)!.reviews,
                  style: Theme.of(context)
                      .textTheme
                      .bodyMedium!
                      .copyWith(fontSize: 13),
                ),
              ],
            )),
      ),
    );
  }
}
