import 'package:flutter/material.dart';
import 'package:tipapp/views/home/scan/success_tip_tp.dart';
import 'package:tipapp/widgets/log_with_text.dart';

class PaymentTipPage extends StatefulWidget {
  const PaymentTipPage({super.key});

  @override
  _PaymentTipPageState createState() => _PaymentTipPageState();
}

class _PaymentTipPageState extends State<PaymentTipPage> {
  bool _isCreditCardSelected = false;
  bool _isPaypalSelected = false;
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    final mediaQuery = MediaQuery.of(context);
    final screenWidth = mediaQuery.size.width;
    final screenHeight = mediaQuery.size.height;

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
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.all(screenWidth * 0.05),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Center(
                  child: LogoWithText(),
                ),
                SizedBox(height: screenHeight * 0.02),
                const Center(
                  child: Text(
                    'Payment',
                    style: TextStyle(
                      fontSize: 20.0,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
                SizedBox(height: screenHeight * 0.01),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.03),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(height: screenHeight * 0.01),
                        CheckboxListTile(
                          title: const Text(
                            "Credit Card",
                            style: TextStyle(
                              fontSize: 20.0,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          value: _isCreditCardSelected,
                          onChanged: (newValue) {
                            setState(() {
                              _isCreditCardSelected = newValue!;
                              if (_isCreditCardSelected) {
                                _isPaypalSelected = false;
                              }
                            });
                          },
                          controlAffinity: ListTileControlAffinity.leading,
                          contentPadding:
                              EdgeInsets.zero, // Removes extra padding
                        ),
                        TextFormField(
                          decoration: InputDecoration(
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10.0),
                            ),
                            labelText: 'Card Holder Name',
                            floatingLabelBehavior: FloatingLabelBehavior.never,
                            prefixIcon:
                                const Icon(Icons.credit_card), // Add icon here
                          ),
                          enabled: !_isPaypalSelected,
                        ),
                        SizedBox(height: screenHeight * 0.01),
                        TextFormField(
                          decoration: InputDecoration(
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10.0),
                            ),
                            labelText: 'Card Number',
                            floatingLabelBehavior: FloatingLabelBehavior.never,
                            prefixIcon:
                                const Icon(Icons.credit_card), // Add icon here
                          ),
                          enabled: !_isPaypalSelected,
                        ),
                        SizedBox(height: screenHeight * 0.01),
                        Row(
                          children: [
                            Expanded(
                              child: TextFormField(
                                decoration: InputDecoration(
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(10.0),
                                  ),
                                  labelText: 'Date',
                                  floatingLabelBehavior:
                                      FloatingLabelBehavior.never,
                                  prefixIcon: const Icon(
                                      Icons.calendar_today), // Add icon here
                                ),
                                enabled: !_isPaypalSelected,
                              ),
                            ),
                            SizedBox(
                                width: screenWidth *
                                    0.03), // Add some space between the two text fields
                            Expanded(
                              child: TextFormField(
                                decoration: InputDecoration(
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(10.0),
                                  ),
                                  labelText: 'CVV',
                                  floatingLabelBehavior:
                                      FloatingLabelBehavior.never,
                                  prefixIcon:
                                      const Icon(Icons.lock), // Add icon here
                                ),
                                enabled: !_isPaypalSelected,
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: screenHeight * 0.01),
                        TextFormField(
                          decoration: InputDecoration(
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10.0),
                            ),
                            labelText: 'Nickname',
                            floatingLabelBehavior: FloatingLabelBehavior.never,
                            prefixIcon:
                                const Icon(Icons.person), // Add icon here
                          ),
                          enabled: !_isPaypalSelected,
                        ),
                        SizedBox(height: screenHeight * 0.02),
                        const Center(child: Text('OR')),
                        SizedBox(height: screenHeight * 0.01),
                        CheckboxListTile(
                          title: const Text(
                            "PayPal",
                            style: TextStyle(
                              fontSize: 20.0,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          value: _isPaypalSelected,
                          onChanged: (newValue) {
                            setState(() {
                              _isPaypalSelected = newValue!;
                              if (_isPaypalSelected) {
                                _isCreditCardSelected = false;
                              }
                            });
                          },
                          controlAffinity: ListTileControlAffinity.leading,
                          contentPadding:
                              EdgeInsets.zero, // Removes extra padding
                        ),
                        TextFormField(
                          decoration: InputDecoration(
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10.0),
                            ),
                            labelText: 'Enter Paypal email',
                            floatingLabelBehavior: FloatingLabelBehavior.never,
                            prefixIcon:
                                const Icon(Icons.email), // Add icon here
                          ),
                          enabled: !_isCreditCardSelected,
                        ),
                        SizedBox(height: screenHeight * 0.03),
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor:
                                  const Color.fromARGB(255, 0, 0, 0),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                              padding: EdgeInsets.symmetric(
                                  vertical: screenHeight * 0.02),
                            ),
                            onPressed: () {
                              if (_formKey.currentState!.validate()) {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (context) =>
                                          const SuccessTipTpPage()),
                                );
                                // Process payment logic
                                print('Processing payment...');
                              }
                            },
                            child: const Text(
                              'Proceed',
                              style:
                                  TextStyle(fontSize: 20, color: Colors.white),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
