import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tipapp/viewModels/review/review_view_model.dart';
import 'package:tipapp/widgets/dataNo/empty_data.dart';
import 'package:tipapp/widgets/log_with_text.dart';
import 'package:tipapp/widgets/review/review_list_item.dart';

class ReviewPage extends StatefulWidget {
  const ReviewPage({super.key});

  @override
  _ReviewPageState createState() => _ReviewPageState();
}

class _ReviewPageState extends State<ReviewPage> {
  @override
  void initState() {
    super.initState();
    // Fetch the reviews when the page is initialized
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<TipReviewModel>().fetchTips();
    });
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
        // actions: [
        //   IconButton(
        //     icon: const Icon(Icons.notification_add_outlined,
        //         size: 30.0, color: Colors.black),
        //     onPressed: () => (),
        //   ),
        // ],
      ),
      body: SafeArea(
        child: LayoutBuilder(builder: (context, constraints) {
          final screenHeight = constraints.maxHeight;
          final screenWidth = constraints.maxWidth;

          return Column(children: [
            Padding(
              padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.02),
              child: Column(
                children: [
                  const Center(
                    child: LogoWithText(),
                  ),
                  SizedBox(height: screenHeight * 0.02),
                  const Text(
                    'Your Reviews',
                    style: TextStyle(
                      fontSize: 20.0,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.02),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(height: screenHeight * 0.02),
                    Padding(
                      padding:
                          EdgeInsets.symmetric(horizontal: screenWidth * 0.05),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: <Widget>[
                          SizedBox(height: screenHeight * 0.02),
                          Consumer<TipReviewModel>(
                            builder: (context, reviewViewModel, child) {
                              if (reviewViewModel.isLoading) {
                                return const Center(
                                  child: CircularProgressIndicator(
                                    color: Colors.black,
                                  ),
                                );
                              } else if (reviewViewModel.errorMessage != null &&
                                  reviewViewModel.errorMessage!.isNotEmpty) {
                                return Center(
                                  child: Text(
                                      'Error: ${reviewViewModel.errorMessage}'),
                                );
                              } else if (reviewViewModel.tips != [] &&
                                  reviewViewModel.tips.isEmpty) {
                                return const Center(
                                  child: NoDataWidget(),
                                );
                              } else if (reviewViewModel.tips != []) {
                                return ListView.builder(
                                  shrinkWrap: true,
                                  physics: const NeverScrollableScrollPhysics(),
                                  itemCount: reviewViewModel.tips.length,
                                  itemBuilder: (context, index) {
                                    final review = reviewViewModel.tips[index];
                                    return ReviewListItem(
                                        name:
                                            "${review.serviceProvider.firstName} "
                                            " ${review.serviceProvider.lastName}",
                                        rating: review.rating,
                                        review: review.review,
                                        date: review.createdAt,
                                        photoUrl: review
                                            .serviceProvider.profilePictureUrl,
                                        comment: review.comment,
                                        photoComment: review
                                            .serviceProvider.profilePictureUrl);
                                  },
                                );
                              } else {
                                return const Center(
                                  child: Text('Something went wrong.'),
                                );
                              }
                            },
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            )
          ]);
        }),
      ),
    );
  }
}
