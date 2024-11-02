import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:flutter_rating_stars/flutter_rating_stars.dart';
import 'package:flutter_svg/svg.dart';
import 'package:tipapp/components/common/core/core.dart';
import 'package:tipapp/config/themes/themes.dart';
import 'package:tipapp/services/tip/tip.service.dart';
import 'package:tipapp/state/tip/tip_bloc.dart';

class ReviewWidget extends StatefulWidget {
  final Tip tip;

  const ReviewWidget({super.key, required this.tip});

  @override
  State<ReviewWidget> createState() => _ReviewWidgetState();
}

class _ReviewWidgetState extends State<ReviewWidget> {
  bool _isReplyVisible = false;
  final TextEditingController _replyController = TextEditingController();

  @override
  void dispose() {
    _replyController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            height: 45,
            width: 45,
            child: CustomNetworkImage(
              url: widget.tip.tipper!.profilePictureURL,
              radius: BorderRadius.circular(25.0),
              placeholder: Image.asset('assets/images/profile.png'),
              size: 45,
            ),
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
                        widget.tip.tipper!.fullName(),
                        style: const TextStyle(fontWeight: FontWeight.bold),
                        overflow: TextOverflow.ellipsis,
                        maxLines: 1,
                      ),
                    ),
                    RatingStars(
                      value: widget.tip.rating.toDouble(),
                      starSize: 15,
                      starSpacing: 5,
                      valueLabelVisibility: false,
                      starOffColor: AppColors.grayLight.withOpacity(0.25),
                      starColor: Colors.amber,
                    ),
                  ],
                ),
                const SizedBox(height: 5.0),
                Text(
                  widget.tip.review.isEmpty ? '-' : widget.tip.review,
                  style: Theme.of(context).textTheme.bodyMediumQuaternary.copyWith(fontWeight: FontWeight.w900),
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 5.0),
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Baseline(
                      baseline: 8.0, // Adjust this to position the icon
                      baselineType: TextBaseline.alphabetic,
                      child: SvgPicture.asset(
                        'assets/images/svg/add-reply-vector.svg',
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
                          _isReplyVisible
                              ? AppLocalizations.of(context)!.hide
                              : (widget.tip.comment.isNotEmpty)
                                  ? AppLocalizations.of(context)!.viewReply
                                  : AppLocalizations.of(context)!.reply,
                          style: Theme.of(context).textTheme.bodySmall!.copyWith(
                                fontWeight: FontWeight.w900,
                              )),
                    ),
                  ],
                ),
                if (_isReplyVisible && widget.tip.comment.isEmpty) ...[
                  const SizedBox(height: 8.0),
                  Row(
                    children: [
                      Expanded(
                        child: SizedBox(
                          height: 40,
                          child: CustomInput(
                            cursorColor: const Color.fromARGB(255, 0, 0, 0),
                            controller: _replyController,
                            hint: AppLocalizations.of(context)!.typeYourReplyHere,
                            filled: false,
                            enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(8.0),
                              borderSide: const BorderSide(color: AppColors.grayLight),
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
                            final response = await TipService.addComment(widget.tip.id, reply);
                            if (response != null) {
                              setState(() => _isReplyVisible = false);
                              Toast.success(AppLocalizations.of(context)!.sentReply);
                              _replyController.clear();
                              context.read<TipBloc>().state.serviceProviderTipPagingController.refresh();
                            }
                          }
                        },
                      ),
                    ],
                  ),
                ],
                if (_isReplyVisible && (widget.tip.comment.isNotEmpty))
                  Padding(
                    padding: const EdgeInsets.only(top: 10.0),
                    child: Text(
                      widget.tip.comment,
                      style: Theme.of(context).textTheme.bodyMediumQuaternary.copyWith(fontWeight: FontWeight.w900),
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
