import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tipapp/viewModels/review/review_rating_summary_view_model.dart';
import 'package:tipapp/viewModels/tipHistory/tip_history_view_model.dart';
import 'package:tipapp/views/home/scan/tip_balance.dart';
import 'package:tipapp/widgets/dataNo/empty_data.dart';
import 'package:tipapp/widgets/log_with_text.dart';
import 'package:tipapp/widgets/review/review_list_reply.dart';

class ReviewWithReplyPage extends StatefulWidget {
  const ReviewWithReplyPage({super.key});

  @override
  _ReviewWithReplyPageState createState() => _ReviewWithReplyPageState();
}

class _ReviewWithReplyPageState extends State<ReviewWithReplyPage> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _loadTipsBasedOnRole();
      _loadRatingsBasedOnRole();
    });
  }

  void _loadTipsBasedOnRole() {
    final viewModel = Provider.of<TipViewModel>(context, listen: false);
    viewModel.loadTipsBasedOnRole();
  }

  void _loadRatingsBasedOnRole() {
    final viewModel =
        Provider.of<RatingSummaryViewModel>(context, listen: false);
    viewModel.fetchRatingSummary();
  }

  final _formKey = GlobalKey<FormState>();

  Widget _buildStarRatingRow(int stars, double percentage) {
    // Ensure valid percentage values
    percentage = percentage.isNaN || percentage.isInfinite ? 0.0 : percentage;

    return Padding(
      padding: const EdgeInsets.only(bottom: 18.0),
      child: Row(
        children: [
          Text(
            '$stars stars',
            style: const TextStyle(fontSize: 12.0, fontWeight: FontWeight.bold),
          ),
          const SizedBox(width: 5.0),
          Expanded(
            child: ClipRRect(
              borderRadius:
                  BorderRadius.circular(13.0), // Add border radius here
              child: LinearProgressIndicator(
                value: percentage / 100,
                color: Color(0xFFF4D11B),
                backgroundColor: const Color.fromARGB(255, 255, 255, 255),
                minHeight: 8.0, // Height of the progress bar
              ),
            ),
          ),
          const SizedBox(width: 15.0),
          Text(
            '${percentage.toStringAsFixed(0)}%',
            style: const TextStyle(fontSize: 12.0, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }

  Widget _buildRatingStars(String rating) {
    if (rating == "NaN") {
      rating = "0";
    }

    List<Widget> stars = [];

    // Convert the rating from String to double
    double ratingValue = double.tryParse(rating) ?? 0.0;

    int fullStars = ratingValue.floor();
    bool hasHalfStar = (ratingValue - fullStars) >= 0.5;

    // Add full stars
    for (int i = 0; i < fullStars; i++) {
      stars.add(const Icon(Icons.star, size: 35.0, color: Colors.amber));
    }

    // Add a half star if necessary
    if (hasHalfStar) {
      stars.add(const Icon(Icons.star_half, size: 35.0, color: Colors.amber));
    }

    // Fill the rest with empty stars
    while (stars.length < 5) {
      stars.add(const Icon(Icons.star_border, size: 35.0, color: Colors.amber));
    }

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: stars,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        forceMaterialTransparency: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
      ),
      body: Consumer<RatingSummaryViewModel>(
        builder: (context, ratingViewModel, child) {
          if (ratingViewModel.isLoading) {
            return const Center(
                child: CircularProgressIndicator(
              valueColor: AlwaysStoppedAnimation<Color>(Colors.black),
            ));
          } else if (ratingViewModel.ratingSummary == null) {
            return const Center(child: Text('Failed to load rating data'));
          } else {
            return SafeArea(
              child: LayoutBuilder(
                builder: (BuildContext context, BoxConstraints constraints) {
                  final screenHeight = constraints.maxHeight;
                  final screenWidth = constraints.maxWidth;

                  // Ensure valid values for screenHeight and screenWidth
                  final validHeight =
                      screenHeight.isFinite ? screenHeight : 0.0;
                  final validWidth = screenWidth.isFinite ? screenWidth : 0.0;

                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Center(
                        child: LogoWithText(),
                      ),
                      // SizedBox(height: validHeight * 0.06),
                      const Center(
                        child: Text(
                          'Reviews',
                          style: TextStyle(
                            fontSize: 20.0,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ),
                      Expanded(
                        child: SingleChildScrollView(
                          padding: EdgeInsets.all(validWidth * 0.02),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Padding(
                                padding: EdgeInsets.all(validWidth * 0.05),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: <Widget>[
                                    // SizedBox(height: validHeight * 0.02),
                                    Container(
                                      decoration: BoxDecoration(
                                        color: Colors
                                            .white, // Background color (#FFF)
                                        borderRadius: BorderRadius.circular(
                                            24.0), // Border radius
                                      ),
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 16.0, vertical: 8.0),
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          _buildRatingStars(
                                            ratingViewModel
                                                .ratingSummary!.overallRating,
                                          ),
                                          const SizedBox(width: 7.0),
                                          Text(
                                            '${ratingViewModel.ratingSummary!.overallRating == "NaN" ? "0" : ratingViewModel.ratingSummary!.overallRating} out of 5',
                                            style:
                                                const TextStyle(fontSize: 15.0),
                                          ),
                                        ],
                                      ),
                                    ),
                                    SizedBox(height: validHeight * 0.03),
                                    Text(
                                      '${ratingViewModel.ratingSummary!.totalRatings} customer ratings',
                                      style: const TextStyle(fontSize: 12.0),
                                    ),
                                    SizedBox(height: validHeight * 0.02),
                                    ...ratingViewModel
                                        .ratingSummary!.ratingsDistribution
                                        .map((distribution) =>
                                            _buildStarRatingRow(
                                              distribution.rating,
                                              double.tryParse(distribution
                                                      .percentage) ??
                                                  0.0,
                                            ))
                                        .toList(),
                                    Container(
                                      color: Color.fromRGBO(0, 0, 0, 0.06),
                                      height: 1,
                                      margin: EdgeInsets.symmetric(vertical: 8),
                                    ),
                                    SizedBox(height: validHeight * 0.02),
                                    const Align(
                                      alignment: Alignment.centerLeft,
                                      child: Text(
                                        'Feedback',
                                        style: TextStyle(
                                          fontSize: 16.0,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                    ),
                                    SizedBox(height: validHeight * 0.02),
                                    Consumer<TipViewModel>(
                                      builder:
                                          (context, reviewViewModel, child) {
                                        if (reviewViewModel.isLoading) {
                                          return const Center(
                                            child: CircularProgressIndicator(
                                              color: Colors.black,
                                            ),
                                          );
                                        } else if (reviewViewModel
                                                    .errorMessage !=
                                                null &&
                                            reviewViewModel
                                                .errorMessage!.isNotEmpty) {
                                          return Center(
                                            child: Text(
                                                'Error: ${reviewViewModel.errorMessage}'),
                                          );
                                        } else if (reviewViewModel.tips !=
                                                null &&
                                            reviewViewModel.tips!.isNotEmpty) {
                                          return ListView.builder(
                                            shrinkWrap: true,
                                            physics:
                                                const NeverScrollableScrollPhysics(),
                                            itemCount:
                                                reviewViewModel.tips!.length,
                                            itemBuilder: (context, index) {
                                              final review =
                                                  reviewViewModel.tips![index];
                                              return ReviewReplyListItem(
                                                tipId: review.tipId,
                                                name:
                                                    "${review.tipper.firstName} ${review.tipper.lastName}",
                                                rating: review.rating,
                                                review: review.review,
                                                date: review.createdAt,
                                                photoUrl: review
                                                    .tipper.profilePictureURL,
                                                comment: review.comment,
                                                photoComment: review
                                                    .tipper.profilePictureURL,
                                              );
                                            },
                                          );
                                        } else {
                                          return const NoDataWidget();
                                          // return const Center(
                                          //     child: Text('No Data Available'));
                                        }
                                      },
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      Column(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          // Other content/widgets go here
                          const SizedBox(
                              height:
                                  16), // You can add spacing or content above the button if needed

                          Padding(
                            padding: const EdgeInsets.all(
                                16.0), // Add some padding to the button
                            child: SizedBox(
                              width: double
                                  .infinity, // Make the button take full width
                              child: ElevatedButton(
                                onPressed: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                        builder: (context) =>
                                            const TipBalancePage()),
                                  );
                                },
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.black,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                ),
                                child: const Padding(
                                  padding: EdgeInsets.symmetric(vertical: 16),
                                  child: Text(
                                    'Tip Balance',
                                    style: TextStyle(
                                        fontSize: 16, color: Colors.white),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  );
                },
              ),
            );
          }
        },
      ),
    );
  }
}
