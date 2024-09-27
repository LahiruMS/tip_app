import 'package:flutter/material.dart';
import 'package:tipapp/widgets/log_with_text.dart';

class AboutUsPage extends StatefulWidget {
  const AboutUsPage({super.key});

  @override
  _AboutUsPageState createState() => _AboutUsPageState();
}

class _AboutUsPageState extends State<AboutUsPage> {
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
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final screenHeight = constraints.maxHeight;
            final screenWidth = constraints.maxWidth;

            return Padding(
              padding: EdgeInsets.all(
                  screenWidth * 0.05), // Adjust padding as needed
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Center(
                    child: LogoWithText(),
                  ),
                  SizedBox(height: screenHeight * 0.03),
                  const Center(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Text(
                          'About US',
                          style: TextStyle(
                            fontSize: 20.0,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        SizedBox(height: 10.0),
                      ],
                    ),
                  ),
                  SizedBox(height: screenHeight * 0.03),
                  // Scrollable section for the content after "About Us"
                  Expanded(
                    child: SingleChildScrollView(
                      child: Padding(
                        padding: EdgeInsets.symmetric(
                            horizontal: screenWidth * 0.03),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Our origins',
                              style: TextStyle(
                                fontSize: 15.0,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                            SizedBox(height: screenHeight * 0.02),
                            const Text(
                              'A British project, TIP TAP THE TIPPING APP has been developed for the service providers. We have faced many challenges during COVID-19, with the world moving towards a cashless society. Therefore, we have developed this website and Applications [App] for you to be digitally [Tipped] and rewarded.\n\n'
                              'TIP TAP THE TIPPING APP\'s technical team includes highly qualified customer service executives, engineers, and developers who have wide expertise in finance, customer services, computer science, programming, and diagnostics.',
                              style: TextStyle(
                                fontSize: 14,
                                fontStyle: FontStyle.normal,
                                fontWeight: FontWeight.w500,
                                color: Color(
                                    0x80000000), // #000 with 50% opacity (0.5)
                                height:
                                    1.71, // 24px line-height equivalent to 171.429%
                              ),
                              // Added line height for better spacing
                            ),
                            SizedBox(height: screenHeight * 0.02),
                            const Text(
                              'Our mission and vision',
                              style: TextStyle(
                                fontSize: 15.0,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                            SizedBox(height: screenHeight * 0.02),
                            const Text(
                              'Our mission and vision are to move with the times and increase the efficiency of the way you are rewarded [Tipped] for your hard work and look towards the future. To accomplish your requirements, we have developed this Website and App.\n\n',
                              style: TextStyle(
                                fontSize: 14,
                                fontStyle: FontStyle.normal,
                                fontWeight: FontWeight.w500,
                                color: Color(
                                    0x80000000), // #000 with 50% opacity (0.5)
                                height:
                                    1.71, // 24px line-height equivalent to 171.429%
                              ), // Added line height for better spacing
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
