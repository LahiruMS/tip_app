import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../state/profile/profile_bloc.dart';
import '../branding.dart';

class CustomAppBarRow2 extends StatelessWidget {
  final String? title;
  final bool isProfileScreen;

  const CustomAppBarRow2({
    this.title,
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
              // Navigate to Home screen when back arrow is clicked
              Navigator.pushNamedAndRemoveUntil(
                context,
                '/home', // Replace with your Home screen route name
                (route) => false, // Removes all routes until the home screen
              );
            },
          ),
          SizedBox(
            width: isProfileScreen ? 20 : 0,
          ),
          // Branding (title) widget
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(top: 25),
              child: Center(
                child: Branding(),
              ),
            ),
          ),

          SizedBox(
            width: isProfileScreen ? 0 : 40,
          ), // Add some space between branding and 'Edit' button
          // Conditional logic for profile screen (only 'Edit' button shown here)
          Padding(
            padding: EdgeInsets.only(top: 10),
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
                : const SizedBox
                    .shrink(), // Return an empty widget when not in profile screen
          ),
        ],
      ),
    );
  }
}
