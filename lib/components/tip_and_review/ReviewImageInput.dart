import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tipapp/state/profile/profile_bloc.dart';
import 'package:tipapp/utils/utils.dart';

import '../common/core/inputs/image_input.dart';

class ReviewImage extends StatelessWidget {
  const ReviewImage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProfileBloc, ProfileState>(
      buildWhen: (previous, current) =>
      previous.profileImage != current.profileImage, // Rebuild when profileImage changes
      builder: (context, state) {
        return ImageInput(
          image: state.profileImage,
          imageUrl: "", // No URL in the ReviewImage widget; you can modify it later if needed
          onImageSelected: (image) =>
              context.read<ProfileBloc>().add(SetProfileImage(image)),
          onImageRemoved: () =>
              context.read<ProfileBloc>().add(RemoveProfileImage()),
          readOnly: false, // Always true (because editMode is always true)
          // placeholder: Image.asset(
          //   'assets/images/profile.png',
          //   fit: BoxFit.contain,
          // ),
          size: screenHeight * 0.15,
          // circular: true,
        );
      },
    );
  }
}
