import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../state/profile/profile_bloc.dart';
import '../branding.dart';

class CustomAppBarRow extends StatelessWidget {
  final String? title;
  final VoidCallback? onBackArrowPressed;
  final VoidCallback? onNotificationPressed;
  final bool isProfileScreen;

  const CustomAppBarRow({
    this.title,
    this.onBackArrowPressed,
    this.onNotificationPressed,
    this.isProfileScreen = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 180.0, // AppBar height
      color: Colors.transparent, // Background color
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Back arrow
          IconButton(
            icon: Padding(
              padding: const EdgeInsets.only(top: 20),
              child: SvgPicture.asset(
                'assets/images/svg/back_arrow.svg',
                height: 24,
                width: 24,
              ),
            ),
            onPressed: () {
              Navigator.pop(context, false);
            },
          ),
          // Branding (title) widget
          const Expanded(
            child: Padding(
              padding: EdgeInsets.only(top: 25),
              child: Center(
                child: Branding(),
              ),
            ),
          ),
          // Conditional logic for profile screen
          Padding(
            padding: EdgeInsets.only(top: 20),
            child: isProfileScreen
                ? TextButton(
                    onPressed: () {
                      // Dispatch the event to set editMode to true
                      context
                          .read<ProfileBloc>()
                          .add(ToggleEditMode(editMode: true));
                    },
                    child: Text(
                      'Edit',
                      style: Theme.of(context).textTheme.headlineSmall,
                    ),
                  )
                : IconButton(
                    icon: SvgPicture.asset(
                      'assets/images/svg/Notifications.svg',
                      height: 24,
                      width: 24,
                    ),
                    onPressed: onNotificationPressed,
                  ),
          ),
        ],
      ),
    );
  }
}
