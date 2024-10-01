import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tipapp/validators/form_validations.dart';
import 'package:tipapp/viewModels/register/register_view_model.dart';
import 'package:tipapp/views/signUp/signup_review.dart';
import 'package:tipapp/widgets/log_with_text.dart';

class BankInformationPage extends StatefulWidget {
  // final String username;
  final String firstName;
  final String lastName;
  final String address;
  final String dob;
  final String phone;
  final String whatsapp;
  final String country;
  final String city;
  final String bio;
  final String userType;
  final String profilePictureURL;

  const BankInformationPage({
    super.key,
    // required this.username,
    required this.firstName,
    required this.lastName,
    required this.address,
    required this.dob,
    required this.phone,
    required this.whatsapp,
    required this.country,
    required this.city,
    required this.bio,
    required this.userType,
    required this.profilePictureURL,
  });

  @override
  _BankInformationState createState() => _BankInformationState();
}

class _BankInformationState extends State<BankInformationPage> {
  final _formKey = GlobalKey<FormState>();
  final _bankNameController = TextEditingController();
  final _accountNumberController = TextEditingController();
  final _ibanNumberController = TextEditingController();
  // final _paypalEmailController = TextEditingController();

  @override
  void dispose() {
    _bankNameController.dispose();
    _accountNumberController.dispose();
    _ibanNumberController.dispose();
    // _paypalEmailController.dispose();
    super.dispose();
  }

  InputDecoration _buildInputDecoration(String labelText, IconData iconData) {
    return InputDecoration(
      labelText: labelText,
      labelStyle: const TextStyle(color: Color.fromARGB(255, 150, 145, 145)),
      floatingLabelBehavior: FloatingLabelBehavior.never,
      prefixIcon: Icon(
        iconData,
        color: const Color.fromARGB(255, 150, 145, 145),
      ),
      filled: true,
      fillColor: const Color.fromARGB(255, 255, 255, 255),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10.0),
      ),
      enabledBorder: const OutlineInputBorder(
        borderSide: BorderSide(
          color: Color.fromARGB(255, 224, 224, 224),
        ),
        borderRadius: BorderRadius.all(Radius.circular(10.0)),
      ),
      focusedBorder: const OutlineInputBorder(
        borderSide: BorderSide(
          color: Color.fromARGB(255, 0, 0, 0),
        ),
        borderRadius: BorderRadius.all(Radius.circular(10.0)),
      ),
      errorMaxLines: 3,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<RegisterViewModel>(
      builder: (context, registerViewModel, child) {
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
                final buttonWidth = screenWidth * 0.96;

                return Column(
                  children: [
                    const Center(
                      child: LogoWithText(),
                    ),
                    Expanded(
                      child: SingleChildScrollView(
                        child: Padding(
                          padding: EdgeInsets.symmetric(
                              horizontal: screenWidth * 0.05),
                          child: Form(
                            key: _formKey,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: <Widget>[
                                const Text(
                                  'Bank Details',
                                  style: TextStyle(
                                    fontSize: 20.0,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                SizedBox(height: screenHeight * 0.02),
                                TextFormField(
                                    controller: _bankNameController,
                                    decoration: _buildInputDecoration(
                                        'Bank Name', Icons.account_balance),
                                    validator: FormValidators.validateBankName),
                                SizedBox(height: screenHeight * 0.02),
                                TextFormField(
                                  controller: _accountNumberController,
                                  keyboardType: TextInputType.phone,
                                  decoration: _buildInputDecoration(
                                      'Account Number', Icons.numbers),
                                  validator:
                                      FormValidators.validateAccountNumber,
                                ),
                                SizedBox(height: screenHeight * 0.02),
                                TextFormField(
                                  controller: _ibanNumberController,
                                  decoration: _buildInputDecoration(
                                      'IBAN Number', Icons.credit_card),
                                  validator: FormValidators.validateIBAN,
                                ),
                                // SizedBox(height: screenHeight * 0.02),
                                // TextFormField(
                                //   controller: _paypalEmailController,
                                //   decoration: _buildInputDecoration(
                                //       'PayPal Email', Icons.paypal),
                                // ),
                                SizedBox(height: screenHeight * 0.10),
                                Center(
                                  child: SizedBox(
                                    width: buttonWidth,
                                    child: ElevatedButton(
                                      onPressed: () async {
                                        // Validate the form
                                        if (_formKey.currentState!.validate()) {
                                          // Extract values from the controllers
                                          final bankName =
                                              _bankNameController.text;
                                          final accountNumber =
                                              _accountNumberController.text;
                                          final ibanNumber =
                                              _ibanNumberController.text;
                                          // final paypalEmail =
                                          //     _paypalEmailController.text;
                                          // Navigate to the SignUpProfileViewPage with the updated details
                                          Navigator.pushReplacement(
                                            context,
                                            MaterialPageRoute(
                                              builder: (context) =>
                                                  SignUpProfileViewPage(
                                                // username: widget.username,
                                                firstName: widget.firstName,
                                                lastName: widget.lastName,
                                                address: widget.address,
                                                dob: widget.dob,
                                                phone: widget.phone,
                                                whatsapp: widget.whatsapp,
                                                country: widget.country,
                                                city: widget.city,
                                                bio: widget.bio,
                                                userType: widget.userType,
                                                profilePictureURL:
                                                    widget.profilePictureURL,
                                                bankName: bankName,
                                                accountNumber: accountNumber,
                                                ibanNumber: ibanNumber,
                                                // paypalEmail: paypalEmail,
                                              ),
                                            ),
                                          );
                                        }
                                      },
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor:
                                            const Color.fromARGB(255, 0, 0, 0),
                                        shape: RoundedRectangleBorder(
                                          borderRadius:
                                              BorderRadius.circular(12),
                                        ),
                                      ),
                                      child: const Padding(
                                        padding:
                                            EdgeInsets.symmetric(vertical: 16),
                                        child: Text(
                                          'Next',
                                          style: TextStyle(
                                              fontSize: 16,
                                              color: Colors.white),
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                                SizedBox(height: screenHeight * 0.02),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
        );
      },
    );
  }
}
