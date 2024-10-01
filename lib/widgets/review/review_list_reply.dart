import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:tipapp/viewModels/review/review_view_model.dart';
import 'package:tipapp/widgets/errorBarSnack/notification_pop.dart';

class ReviewReplyListItem extends StatefulWidget {
  final int tipId;
  final String name;
  final int rating;
  final String review;
  final DateTime date;
  final String photoUrl;
  final String? comment;
  final String? photoComment;

  const ReviewReplyListItem({
    super.key,
    required this.tipId,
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

class _ReviewListItemState extends State<ReviewReplyListItem> {
  bool _isReplyVisible = false;
  bool _isReplySent = false; // Tracks if a reply was successfully sent
  final TextEditingController _replyController = TextEditingController();

  @override
  void dispose() {
    _replyController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final tipReviewModel = Provider.of<TipReviewModel>(context, listen: true);

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(
            backgroundImage: widget.photoUrl.isNotEmpty
                ? NetworkImage(widget.photoUrl)
                : Image.asset('lib/utils/home/myprofile.png').image,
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
                        overflow: TextOverflow.ellipsis, // Apply ellipsis
                        maxLines: 1, // Ensure it only shows one line
                      ),
                    ),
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
                if (widget.review != null && widget.review.isNotEmpty)
                  Column(
                    children: [
                      const SizedBox(height: 5.0),
                      Text(
                        widget.review,
                        style: const TextStyle(
                          fontSize: 13.0, // Set font size to 12 pixels
                          fontStyle:
                              FontStyle.normal, // Set font style to normal
                          fontWeight: FontWeight
                              .w900, // Set font weight to 500 (medium)
                          color: Color.fromRGBO(0, 0, 0,
                              0.40), // Set color to rgba(0, 0, 0, 0.40)
                        ),
                      ),
                      const SizedBox(height: 5.0),
                    ],
                  ),
                const SizedBox(height: 5.0),
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Baseline(
                      baseline: 8.0, // Adjust this to position the icon
                      baselineType: TextBaseline.alphabetic,
                      child: SvgPicture.asset(
                        'lib/utils/svg/add-reply-vector.svg',
                        color: Colors.grey,
                        fit: BoxFit.contain,
                        width: 8.0, // Adjust size as needed
                        height: 14.0, // Adjust size as needed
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
                        // Show "View Reply" if reply is sent or a comment exists
                        _isReplyVisible
                            ? 'Hide'
                            : (_isReplySent || widget.comment != null)
                                ? 'View Reply'
                                : 'Reply',
                        style: const TextStyle(
                          fontSize: 12.0,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    // const Spacer(),
                    // if (!_isReplyVisible)
                    //   Text(
                    //     'Posted on ${DateFormat('dd.MM.yy').format(widget.date)}',
                    //     style: const TextStyle(
                    //       fontSize: 12.0,
                    //       color: Colors.grey,
                    //     ),
                    //   ),
                  ],
                ),
                // Show input field if reply is not sent and comment is not available
                if (_isReplyVisible &&
                    !_isReplySent &&
                    widget.comment == null) ...[
                  const SizedBox(height: 8.0),
                  Row(
                    children: [
                      Expanded(
                        child: Container(
                          height: 40,
                          child: TextField(
                            cursorColor: const Color.fromARGB(255, 0, 0, 0),
                            controller: _replyController,
                            decoration: InputDecoration(
                              hintText: 'Type your reply here',
                              hintStyle: TextStyle(
                                color: Colors.grey[400],
                                // Set the font family to Poppins
                                fontSize: 15.0, // Set font size to 12 pixels
                              ),
                              filled: true,
                              fillColor: Colors.transparent,
                              contentPadding: const EdgeInsets.symmetric(
                                  vertical: 8.0, horizontal: 8.0),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(10.0),
                              ),
                              enabledBorder: OutlineInputBorder(
                                borderSide: const BorderSide(
                                  color: Color.fromARGB(255, 0, 0,
                                      0), // Set the enabled border color
                                ),
                                borderRadius: BorderRadius.circular(10.0),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderSide: const BorderSide(
                                  color: Colors
                                      .black, // Set the focused border color to black
                                ),
                                borderRadius: BorderRadius.circular(10.0),
                              ),
                            ),
                            style: const TextStyle(
                                // Set the font family to Poppins
                                fontSize: 15.0, // Set font size to 12 pixels
                                fontStyle: FontStyle
                                    .normal, // Set font style to normal
                                fontWeight: FontWeight
                                    .w100, // Set font weight to 500 (medium)
                                color: Colors
                                    .black // Set color to black with 20% opacity
                                ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 4.0),
                      IconButton(
                        icon: const Icon(Icons.send),
                        color: Colors.black,
                        onPressed: () async {
                          String reply = _replyController.text.trim();
                          if (reply.isNotEmpty) {
                            await tipReviewModel.updateTipSend(
                                widget.tipId, reply);
                            if (!mounted) return;

                            if (tipReviewModel.currentTip != null) {
                              setState(() {
                                _isReplySent = true;
                                _isReplyVisible = false;
                              });
                              ToastNotification.showSuccessToast(
                                  context, "Sent Reply");
                            } else if (tipReviewModel.errorMessage != null) {
                              ToastNotification.showErrorToast(
                                  context, tipReviewModel.errorMessage!);
                            } else {
                              ToastNotification.showErrorToast(
                                  context, "Failed to send reply");
                            }
                            _replyController.clear();
                          }
                        },
                      ),
                    ],
                  ),
                ],
                // Show comment only when reply is sent or comment exists and is visible
                if (_isReplyVisible && (widget.comment != null || _isReplySent))
                  Padding(
                    padding: const EdgeInsets.only(top: 10.0),
                    child: Text(
                      widget.comment ??
                          tipReviewModel.currentTip?.comment ??
                          '',
                      style: const TextStyle(
                        fontSize: 13.0, // Set font size to 12 pixels
                        fontStyle: FontStyle.normal, // Set font style to normal
                        fontWeight:
                            FontWeight.w900, // Set font weight to 500 (medium)
                        color: Color.fromRGBO(
                            0, 0, 0, 0.40), // Set color to rgba(0, 0, 0, 0.40)
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
