import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class ReviewTipListItem extends StatelessWidget {
  final String name;
  final String amount;
  final DateTime date;
  final String photoUrl; // This will be a network URL

  const ReviewTipListItem({
    super.key,
    required this.name,
    required this.amount,
    required this.date,
    required this.photoUrl,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // CircleAvatar for the profile photo
          CircleAvatar(
            backgroundImage: photoUrl.isNotEmpty
                ? NetworkImage(photoUrl)
                : Image.asset('lib/utils/home/myprofile.png')
                    .image, // Use NetworkImage for network URLs
            radius: 20.0, // Adjust the radius as needed
            onBackgroundImageError: (_, __) {
              // Fallback in case of an error
              // Optionally you can use a default asset image or a placeholder
              // _displayFallbackImage();
            },
          ),
          const SizedBox(width: 10.0), // Spacing between the photo and the name
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Row to align name and amount
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    SizedBox(
                      width: 190, // Adjust width to ensure truncation occurs
                      child: Text(
                        name,
                        style: const TextStyle(
                            fontSize: 14.0, fontWeight: FontWeight.bold),
                        overflow: TextOverflow.ellipsis,
                        maxLines: 1, // Ensures text stays on one line
                      ),
                    ),
                    Text(
                      'AED $amount', // Ensure amount is formatted correctly
                      style: const TextStyle(
                        fontSize: 14.0,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 5.0),
                Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    DateFormat('dd.MM.yy').format(date),
                    style: const TextStyle(
                      fontSize: 14.0,
                      color: Colors.grey,
                    ),
                  ),
                ),
                const SizedBox(height: 8.0),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
