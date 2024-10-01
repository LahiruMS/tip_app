import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:intl/intl.dart';

class ReviewListItem extends StatefulWidget {
  final String name;
  final int rating;
  final String review;
  final DateTime date;
  final String photoUrl;
  final String? comment;
  final String? photoComment;

  const ReviewListItem({
    super.key,
    required this.name,
    required this.rating,
    required this.review,
    required this.date,
    required this.photoUrl,
    this.comment,
    this.photoComment,
  });

  @override
  _ReviewListItemState createState() => _ReviewListItemState();
}

class _ReviewListItemState extends State<ReviewListItem> {
  bool _isReplyVisible = false;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(
            backgroundImage: widget.photoUrl.isNotEmpty
                ? NetworkImage(widget.photoUrl)
                : const AssetImage('lib/utils/home/myprofile.png') as ImageProvider,
            radius: 20.0,
          ),
          const SizedBox(width: 10.0),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(
                        widget.name,
                        style: const TextStyle(fontWeight: FontWeight.bold),
                        overflow: TextOverflow.ellipsis, // Ensure long names are truncated
                        maxLines: 1,
                      ),
                    ),
                    const SizedBox(width: 10.0), // Add spacing before rating stars
                    Row(
                      children: [
                        for (int i = 0; i < widget.rating; i++)
                          const Icon(
                            Icons.star,
                            color: Colors.amber,
                            size: 20.0,
                          ),
                        for (int i = 0; i < 5 - widget.rating; i++)
                          const Icon(
                            Icons.star_outline,
                            color: Colors.amber,
                            size: 20.0,
                          ),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 5.0),
                Text(
                  widget.review,
                  style: const TextStyle(
                    fontSize: 13.0,
                    fontWeight: FontWeight.w900,
                    color: Color.fromRGBO(0, 0, 0, 0.40),
                  ),
                  maxLines: 3, // Limit review text to prevent overflow
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 5.0),
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    if (widget.comment != null) ...[
                      Baseline(
                        baseline: 8.0,
                        baselineType: TextBaseline.alphabetic,
                        child: SvgPicture.asset(
                          'lib/utils/svg/add-reply-vector.svg',
                          color: Colors.grey,
                          fit: BoxFit.contain,
                          width: 8.0,
                          height: 14.0,
                        ),
                      ),
                      const SizedBox(width: 4.0),
                      GestureDetector(
                        onTap: () {
                          setState(() {
                            _isReplyVisible = !_isReplyVisible;
                          });
                        },
                        child: Text(
                          _isReplyVisible ? 'Hide Reply' : 'View Reply',
                          style: const TextStyle(
                            fontSize: 12.0,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                    const Spacer(), // Push "Posted on" text to the right
                    Flexible(
                      child: Text(
                        'Posted on ${DateFormat('dd.MM.yy').format(widget.date)}',
                        style: const TextStyle(
                          fontSize: 12.0,
                          color: Colors.grey,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
                if (_isReplyVisible && widget.comment != null) ...[
                  const SizedBox(height: 8.0),
                  Row(
                    children: [
                      if (widget.photoComment != null)
                        CircleAvatar(
                          backgroundImage: widget.photoUrl.isNotEmpty
                              ? NetworkImage(widget.photoUrl)
                              : AssetImage('lib/utils/home/myprofile.png') as ImageProvider,
                          radius: 15.0,
                        ),
                      if (widget.photoComment != null)
                        const SizedBox(width: 8.0),
                      Expanded(
                        child: Text(
                          widget.comment!,
                          style: const TextStyle(
                            fontSize: 13.0,
                            fontWeight: FontWeight.w900,
                            color: Color.fromRGBO(0, 0, 0, 0.40),
                          ),
                          maxLines: 3, // Limit reply text to prevent overflow
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}
