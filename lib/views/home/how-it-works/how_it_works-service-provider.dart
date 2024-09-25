import 'package:flutter/material.dart';
import 'package:tipapp/widgets/log_with_text.dart';
import 'package:flutter_svg/flutter_svg.dart';

class HowItWorksServiceProvider extends StatefulWidget {
  const HowItWorksServiceProvider({Key? key}) : super(key: key);

  @override
  _HowItWorksState createState() => _HowItWorksState();
}

class _HowItWorksState extends State<HowItWorksServiceProvider> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  final List<Map<String, String>> _steps = [
    {
      'title': 'Click Tip Balance Icon',
      'description':
          'On the home page, click on the "Tip Balance" icon to view your balance.',
      'svgPath': 'lib/utils/svg/tip-balance-black.svg',
    },
    {
      'title': 'View Tip Balance',
      'description':
          'You can see your total tip balance and available amount to withdraw.',
      'svgPath': '',

    },
    {
      'title': 'Click the Withdraw Option',
      'description': 'Click on the "Withdraw" button to proceed.',
      'svgPath': 'lib/utils/svg/withdraw-option.svg',
    },
    {
      'title': 'Enter Withdraw Amount',
      'description':
          'Enter the amount you want to withdraw, then click the "Withdraw" button to complete the process.',
      'svgPath': '',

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
