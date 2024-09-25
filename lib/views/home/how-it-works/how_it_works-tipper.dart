import 'package:flutter/material.dart';
import 'package:tipapp/widgets/log_with_text.dart';
import 'package:flutter_svg/flutter_svg.dart';

class HowItWorksTipper extends StatefulWidget {
  const HowItWorksTipper({Key? key}) : super(key: key);

  @override
  _HowItWorksState createState() => _HowItWorksState();
}

class _HowItWorksState extends State<HowItWorksTipper> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

final List<Map<String, String>> _steps = [
    {
      'title': 'Scan QR Code',
      'description':
          'On the home page, scan the QR code to get the service provider details.',
      'svgPath': 'lib/utils/svg/qr-code.svg',
    },
    {
      'title': 'View Service Provider Details',
      'description':
          'You will get the service provider details after scanning the QR code.',
      'svgPath': '',
    },
    {
      'title': 'Click Tip & Service Review',
      'description':
          'Under the service provider details, click the "Tip & Service Review" button.',
      'svgPath': 'lib/utils/svg/tips-reviews-button.svg',
    },
    {
      'title': 'Add Tip, Rating, and Comment',
      'description':
          'Enter the amount you want to tip, the rating you wish to give, and a description or comment.',
      'svgPath': '',
    },
    {
      'title': 'Submit Your Tip & Review',
      'description':
          'Click the "Submit" button to confirm your tip and review.',
      'svgPath': 'lib/utils/svg/submit-button.svg',
    },
    {
      'title': 'Choose Payment Method',
      'description':
          'If you have a saved card, you can proceed with it. If you want to use a new card, click the "Add Card" button. Otherwise, skip the next step.',
      'svgPath': 'lib/utils/svg/payment-method.svg',
    },
    {
      'title': 'Add Card Details',
      'description':
          'Enter your card details. Both Visa and MasterCard are allowed.',
      'svgPath': '',
    },
    {
      'title': 'Proceed with Payment',
      'description': 'Click the "Proceed" button to complete the payment.',
      'svgPath': 'lib/utils/svg/proceed-button.svg',
    },
  ];


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.of(context).pop(),
        ),
        elevation: 0,
      ),
      body: Column(
        children: [
          const Center(child: LogoWithText()), // Assuming you have this widget
          const SizedBox(height: 20),
          Text(
            'How It Works',
            style: TextStyle(
              color: Colors.black,
              fontFamily: 'Poppins',
              fontSize: 18,
              fontWeight: FontWeight.w600,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 20),
          Expanded(
            child: PageView.builder(
              controller: _pageController,
              itemCount: _steps.length,
              onPageChanged: (int page) {
                setState(() {
                  _currentPage = page;
                });
              },
              itemBuilder: (context, index) {
                return Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SvgPicture.asset(
                      _steps[index]['svgPath']!,
                      width: 40,
                      height: 40,
                    ),
                    // Image.asset(
                    //   _steps[index]['image']!,
                    //   height: 200,
                    //   width: 200,
                    //   fit: BoxFit.contain,
                    // ),
                    const SizedBox(height: 20),
                    Text(
                      _steps[index]['title']!,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 40),
                      child: Text(
                        _steps[index]['description']!,
                        textAlign: TextAlign.center,
                        style: TextStyle(fontSize: 16),
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(
              _steps.length,
              (index) => Container(
                margin: const EdgeInsets.symmetric(horizontal: 5),
                width: 10,
                height: 10,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: _currentPage == index ? Colors.black : Colors.grey,
                ),
              ),
            ),
          ),
          const SizedBox(height: 40),
        ],
      ),
    );
  }
}
