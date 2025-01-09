import 'dart:io'; // Import File class

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:flutter_svg/svg.dart';
import 'package:image_picker/image_picker.dart';
import 'package:tipapp/state/tip/tip_bloc.dart';

import '../../config/themes/colors.dart';
import '../common/core/buttons/rounded_text_button/reusable_button.dart';
import '../common/core/inputs/custom_input.dart';

class ReviewInput extends StatelessWidget {
  const ReviewInput({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<TipBloc, TipState>(
      buildWhen: (previous, current) =>
          previous.reviewController != current.reviewController ||
          previous.reviewImageUrl != current.reviewImageUrl,
      builder: (context, tipState) {
        bool isImageSelected = tipState.reviewImageUrl != null &&
            tipState.reviewImageUrl!.isNotEmpty;

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Feedback",
              style: TextStyle(
                  fontWeight: FontWeight.w500,
                  fontSize: 14,
                  color: AppColors.primary),
            ),
            // The Custom Input Field
            const SizedBox(height: 10),
            CustomInput(
              controller: tipState.reviewController,
              hint: AppLocalizations.of(context)!.typeHere,
              readOnly: false,
              floatingLabelBehavior: FloatingLabelBehavior.always,
              maxLength: 250,
              minLines: 1,
              maxLines: 7,
              suffixIcon: IconButton(
                icon: const Icon(Icons.attach_file),
                onPressed: () async {
                  // Trigger the image selection process with dialog box
                  await _showImageSourceDialog(context);
                },
              ),
            ),
            const SizedBox(height: 10),
            // Display selected image with its name and remove icon
            if (tipState.reviewImageUrl != null &&
                tipState.reviewImageUrl!.isNotEmpty)
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(9),
                  color: Colors.white,
                  border: Border.all(color: Colors.grey, width: 1),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(2.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      // Display selected image
                      if (tipState.reviewImageUrl != null &&
                          tipState.reviewImageUrl!.isNotEmpty)
                        Padding(
                          padding: const EdgeInsets.all(5),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(8.0),
                            child: Image.network(
                              tipState.reviewImageUrl!,
                              width: 35,
                              height: 35,
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),

                      // Image URL text (if needed)
                      Expanded(
                        child: Text(
                          tipState.reviewImageUrl!.split('/').last,
                          style: Theme.of(context).textTheme.bodySmall!,
                        ),
                      ),
                      const SizedBox(width: 5),
                      // Remove icon
                      IconButton(
                        icon: const Icon(Icons.close, color: Colors.black),
                        onPressed: () {
                          // Dispatch the event to remove the image
                          context.read<TipBloc>().add(RemoveReviewImage());
                        },
                      ),
                    ],
                  ),
                ),
              ),
            const SizedBox(height: 10), // Add some space

            SizedBox(height: isImageSelected ? 190 : 240),
            ReusableNextButton(
              onPressed: () {
                // Dispatch the OnNextButtonPressed event
                context
                    .read<TipBloc>()
                    .add(OnNextButtonPressed(context: context));
              },
            ),
            SizedBox(height: 32),
          ],
        );
      },
    );
  }

  // Function to show the image source dialog
  Future<void> _showImageSourceDialog(BuildContext context) async {
    showDialog(
      context: context,
      builder: (context) {
        return Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 20, vertical: 50),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const SizedBox(
                        height: 5), // Adjust spacing for the SVG placement

                    // Gallery button
                    GestureDetector(
                      onTap: () async {
                        final File? image =
                            await pickImage(ImageSource.gallery);
                        if (image != null) {
                          context.read<TipBloc>().add(UploadReviewImage(image));
                        }
                        Navigator.of(context).pop(); // Close the dialog
                      },
                      child: Container(
                        width: 248,
                        height: 117,
                        padding: const EdgeInsets.symmetric(
                            vertical: 5, horizontal: 24),
                        decoration: BoxDecoration(
                          border: Border.all(color: Colors.black, width: 1),
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            SvgPicture.asset(
                              'assets/images/svg/upload_image.svg',
                              width: 46,
                              height: 46,
                            ),
                            const SizedBox(width: 10),
                            const Text(
                              'Upload an image',
                              style: TextStyle(
                                fontSize: 16,
                                color: Colors.black,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),

                    const SizedBox(height: 15),

                    // Camera button
                    GestureDetector(
                      onTap: () async {
                        final File? image = await pickImage(ImageSource.camera);
                        if (image != null) {
                          context.read<TipBloc>().add(UploadReviewImage(image));
                        }
                        Navigator.of(context).pop(); // Close the dialog
                      },
                      child: Container(
                        width: 250,
                        height: 36,
                        decoration: BoxDecoration(
                          border: Border.all(color: Colors.black, width: 1),
                          borderRadius: BorderRadius.circular(8),
                          color: Colors.black,
                        ),
                        child: const Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              'Take a picture',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w400,
                                color: Colors.white,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              // White Half-Circle
              Positioned(
                top: -60, // Adjust height above the dialog
                left: 0,
                right: 0,
                child: Center(
                  child: Container(
                    width: 60,
                    height: 60,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius:
                          BorderRadius.circular(60), // Make it a half-circle
                    ),
                  ),
                ),
              ),
              // Upload Icon Positioned on the Half-Circle
              Positioned(
                top: -60, // Adjust overlap
                left: 0,
                right: 0,
                child: Center(
                  child: SvgPicture.asset(
                    'assets/images/svg/upload.svg',
                    width: 84,
                    height: 84,
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  // Function to pick an image using the image_picker package
  Future<File?> pickImage(ImageSource source) async {
    final ImagePicker picker = ImagePicker();
    final XFile? pickedFile = await picker.pickImage(source: source);
    if (pickedFile != null) {
      return File(pickedFile.path);
    }
    return null;
  }
}
