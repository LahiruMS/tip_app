import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:tipapp/views/home/scan/success_tip_tp.dart';
import 'package:tipapp/widgets/log_with_text.dart';
import 'package:tipapp/widgets/myProfile/devider.dart';

class PaymentAddPage extends StatefulWidget {
  const PaymentAddPage({super.key});

  @override
  _PaymentAddPageState createState() => _PaymentAddPageState();
}

class _PaymentAddPageState extends State<PaymentAddPage> {
  bool _isCreditCardSelected = true;
  bool _isPaypalSelected = false;
  final _formKey = GlobalKey<FormState>();
  final List<Map<String, String>> _savedCards = [
    {'type': 'Visa', 'number': '****6788'},
    {'type': 'MasterCard', 'number': '****1234'}
  ];

  @override
  Widget build(BuildContext context) {
    final mediaQuery = MediaQuery.of(context);
    final screenWidth = mediaQuery.size.width;
    final screenHeight = mediaQuery.size.height;

    IconData getCardIcon(String cardType) {
      switch (cardType) {
        case 'Visa':
          return FontAwesomeIcons.ccVisa;
        case 'MasterCard':
          return FontAwesomeIcons.ccMastercard;
        default:
          return FontAwesomeIcons.creditCard;
      }
    }

    double fieldHeight = 50.0; // Reduced height for all fields
    double fieldSpacing =
        screenHeight * 0.015; // Consistent spacing between fields

    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 28,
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
            padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.03),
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
                SizedBox(height: fieldSpacing),
                Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(
                        height: fieldHeight,
                        child: CheckboxListTile(
                          title: const Text(
                            "Card",
                            style: TextStyle(
                              fontSize: 16.0,
                              fontWeight: FontWeight.bold,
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
                          contentPadding: EdgeInsets.zero,
                          activeColor: Colors.black,
                          visualDensity: const VisualDensity(horizontal: -4),
                        ),
                      ),
                      SizedBox(height: fieldSpacing),
                      IgnorePointer(
                        ignoring: _isPaypalSelected,
                        child: Opacity(
                          opacity: _isPaypalSelected ? 0.5 : 1.0,
                          child: Column(
                            children: [
                              Column(
                                children: _savedCards.map((card) {
                                  return Container(
                                    margin: EdgeInsets.symmetric(
                                        vertical: fieldSpacing / 2),
                                    padding: EdgeInsets.symmetric(
                                        horizontal: screenWidth * 0),
                                    decoration: BoxDecoration(
                                      border: Border.all(color: Colors.grey),
                                      borderRadius: BorderRadius.circular(10.0),
                                      color: const Color(0xFFFBFCFF),
                                    ),
                                    child: ListTile(
                                      leading: FaIcon(
                                        getCardIcon(card['type']!),
                                        color: Colors.black,
                                      ),
                                      title: Text(
                                          '${card['type']} ${card['number']}'),
                                      trailing: Container(
                                        padding: const EdgeInsets.all(2.0),
                                        decoration: const BoxDecoration(
                                          color: Colors.black,
                                          shape: BoxShape.circle,
                                        ),
                                        child: const Icon(
                                          Icons.done,
                                          color: Colors.white,
                                          size: 15.0,
                                        ),
                                      ),
                                    ),
                                  );
                                }).toList(),
                              ),
                              SizedBox(height: fieldSpacing),
                              SizedBox(
                                width: double.infinity,
                                child: OutlinedButton(
                                  onPressed: _isPaypalSelected
                                      ? null
                                      : () {
                                          // Navigate to add new card page or show a dialog
                                        },
                                  style: OutlinedButton.styleFrom(
                                    side: const BorderSide(
                                        color:
                                            Color.fromARGB(255, 154, 154, 154)),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    padding: EdgeInsets.symmetric(
                                        vertical: fieldHeight / 5),
                                  ),
                                  child: const Text(
                                    'Add a New Card',
                                    style: TextStyle(
                                        fontSize: 20,
                                        color:
                                            Color.fromARGB(255, 167, 165, 165)),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      SizedBox(height: fieldSpacing),
                      buildSeparator("OR"),
                      SizedBox(height: fieldSpacing),
                      SizedBox(
                        height: fieldHeight,
                        child: CheckboxListTile(
                          title: const Text(
                            "PayPal",
                            style: TextStyle(
                              fontSize: 16.0,
                              fontWeight: FontWeight.bold,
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
                          contentPadding: EdgeInsets.zero,
                          activeColor: Colors.black,
                          visualDensity: const VisualDensity(horizontal: -4),
                        ),
                      ),
                      SizedBox(height: fieldSpacing),
                      SizedBox(
                        height: fieldHeight,
                        child: TextFormField(
                          decoration: InputDecoration(
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10.0),
                            ),
                            labelText: 'Enter Paypal email',
                            floatingLabelBehavior: FloatingLabelBehavior.never,
                            prefixIcon: const Icon(
                              Icons.email,
                              color: Colors.black,
                            ),
                            filled: true,
                            fillColor: const Color(0xFFFBFCFF),
                            contentPadding: EdgeInsets.symmetric(
                                vertical: fieldHeight / 3,
                                horizontal: screenWidth * 0.03),
                          ),
                          enabled: !_isCreditCardSelected,
                        ),
                      ),
                      SizedBox(height: screenHeight * 0.03),
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color.fromARGB(255, 0, 0, 0),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                            padding:
                                EdgeInsets.symmetric(vertical: fieldHeight / 4),
                          ),
                          onPressed: () {
                            if (_formKey.currentState!.validate()) {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) =>
                                      const SuccessTipTpPage(),
                                ),
                              );
                              // Process payment logic
                              print('Processing payment...');
                            }
                          },
                          child: const Text(
                            'Proceed',
                            style: TextStyle(fontSize: 20, color: Colors.white),
                          ),
                        ),
                      ),
                    ],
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
