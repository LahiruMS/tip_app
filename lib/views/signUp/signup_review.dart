import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:tipapp/validators/form_validations.dart';
import 'package:tipapp/viewModels/register/register_view_model.dart';
import 'package:tipapp/viewModels/upload/url_upload_view_model.dart';
import 'package:tipapp/views/home/home.dart';
import 'package:tipapp/widgets/errorBarSnack/notification_pop.dart';
import 'package:tipapp/widgets/log_with_text.dart';
import 'package:tipapp/widgets/myProfile/devider.dart';
import 'package:tipapp/widgets/myProfile/row_of_fields_widget.dart';
import 'package:tipapp/widgets/myProfile/text_field_widget.dart';

class SignUpProfileViewPage extends StatefulWidget {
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
  final String? bankName;
  final String? accountNumber;
  final String? ibanNumber;
  final String? paypalEmail;

  const SignUpProfileViewPage({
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
    this.bankName,
    this.accountNumber,
    this.ibanNumber,
    this.paypalEmail,
  });

  @override
  _SignUpProfileViewPageState createState() => _SignUpProfileViewPageState();
}

class _SignUpProfileViewPageState extends State<SignUpProfileViewPage> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  // late final TextEditingController _usernameController;
  late final TextEditingController _firstNameController;
  late final TextEditingController _lastNameController;
  late final TextEditingController _addressController;
  late final TextEditingController _dobController;
  late final TextEditingController _phoneController;
  late final TextEditingController _whatsappController;
  late final TextEditingController _countryController;
  late final TextEditingController _cityController;
  late final TextEditingController _bioController;
  late final TextEditingController _bankName;
  late final TextEditingController _accountNumber;
  late final TextEditingController _ibanNumber;
  late final TextEditingController _paypalEmail;
  late final TextEditingController _cardDetails;

  bool _isEditMode = false;
  File? _image;
  String? _uploadedProfilePictureUrl;
  bool isLoading = false;

  // Function to pick and upload image
  Future<void> _pickImage() async {
    final picker = ImagePicker();
    final pickedFile = await picker.pickImage(source: ImageSource.gallery);

    if (pickedFile != null) {
      setState(() {
        _image = File(pickedFile.path); // Store the picked image
      });

      // Start the upload process
      final uploadViewModel =
          Provider.of<UploadViewModel>(context, listen: false);
      await uploadViewModel.uploadFile(_image!.path);

      if (uploadViewModel.uploadResponse == null) {
        ToastNotification.showErrorToast(context, "Image upload failed.");
      } else {
        setState(() {
          _uploadedProfilePictureUrl =
              uploadViewModel.uploadResponse!.fileUrl; // Store the uploaded URL
        });
      }
    } else {
      if (kDebugMode) {
        print('No image selected.');
      }
    }
  }

  @override
  void initState() {
    super.initState();
    // _usernameController = TextEditingController(text: widget.username);
    _firstNameController = TextEditingController(text: widget.firstName);
    _lastNameController = TextEditingController(text: widget.lastName);
    _addressController = TextEditingController(text: widget.address);
    _dobController = TextEditingController(text: widget.dob);
    _phoneController = TextEditingController(text: widget.phone);
    _whatsappController = TextEditingController(text: widget.whatsapp);
    _countryController = TextEditingController(text: widget.country);
    _cityController = TextEditingController(text: widget.city);
    _bioController = TextEditingController(text: widget.bio);

    _bankName = TextEditingController(text: widget.bankName);
    _accountNumber = TextEditingController(text: widget.accountNumber);
    _ibanNumber = TextEditingController(text: widget.ibanNumber);
    _paypalEmail = TextEditingController(text: widget.paypalEmail);
    _cardDetails = TextEditingController(text: "");
  }

  void _clearImage() {
    setState(() {
      _image = null; // Clear the selected image
      _uploadedProfilePictureUrl = null;
    });
  }

  void _toggleEditMode() {
    setState(() {
      _isEditMode = !_isEditMode;
    });
  }

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;
    final verticalSpacing = screenHeight * 0.03;
    final verticalSpacingEdit = screenHeight * 0.005;
    const double imageSize = 0.14;

    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 34,
        forceMaterialTransparency: true,
        leading: _isEditMode
            ? IconButton(
                icon: const Icon(Icons.arrow_back), // Add the back button icon
                onPressed: () {
                  // Update the state or perform any other action on back button press
                  setState(() {
                    _isEditMode = false; // Reset the edit mode or any state
                  });
                },
              )
            : null, // Show no leading widget if not in edit mode
        actions: [
          if (!_isEditMode && !isLoading) // Show "Edit" text button only if not in edit mode
            TextButton(
              onPressed: _toggleEditMode,
              child: const Text(
                "Edit",
                style: TextStyle(
                    color: Color.fromARGB(255, 0, 0, 0), fontSize: 16),
              ),
            ),
        ],
      ),
      body: SafeArea(
        child: Consumer<RegisterViewModel>(
          builder: (context, registerViewModel, child) {
            return Column(
              children: [
                const Center(
                  child: LogoWithText(),
                ),
                // SizedBox(height: screenHeight * 0.02),
                if (_isEditMode)
                  const Center(
                    child: Padding(
                      padding: EdgeInsets.only(
                        bottom:
                            12.0, // You can adjust these based on your requirement
                      ),
                      child: Text(
                        'Edit Profile',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                          color: Colors.black,
                        ),
                      ),
                    ),
                  ),
                SizedBox(height: screenHeight * 0.02),
                Expanded(
                  child: Container(
                    decoration: BoxDecoration(
                      color: _isEditMode ? Colors.white : Colors.transparent,
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(screenWidth * 0.05),
                        topRight: Radius.circular(screenWidth * 0.05),
                      ),
                    ),
                    child: Scrollbar(
                      child: SingleChildScrollView(
                        padding: EdgeInsets.all(screenWidth * 0.02),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Padding(
                              padding: !_isEditMode
                                  ? EdgeInsets.symmetric(
                                      horizontal: screenWidth * 0.05)
                                  : EdgeInsets.all(screenWidth * 0.02),
                              child: Form(
                                key: _formKey,
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Center(
                                      child: GestureDetector(
                                        onTap: _isEditMode ? _pickImage : null,
                                        child: SizedBox(
                                          height: screenHeight * imageSize,
                                          width: screenHeight * imageSize,
                                          child: ClipRRect(
                                            borderRadius:
                                                BorderRadius.circular(10.0),
                                            child: _image != null
                                                ? Image.file(
                                                    _image!,
                                                    fit: BoxFit.cover,
                                                  )
                                                : (_uploadedProfilePictureUrl !=
                                                        null
                                                    ? Image.network(
                                                        _uploadedProfilePictureUrl!,
                                                        fit: BoxFit.cover,
                                                      )
                                                    : widget.profilePictureURL
                                                            .isNotEmpty
                                                        ? Image.network(
                                                            widget
                                                                .profilePictureURL,
                                                            fit: BoxFit.cover,
                                                            errorBuilder:
                                                                (context, error,
                                                                    stackTrace) {
                                                              return Image
                                                                  .asset(
                                                                'lib/utils/home/myprofile.png',
                                                                fit: BoxFit
                                                                    .cover,
                                                              );
                                                            },
                                                          )
                                                        : Image.asset(
                                                            'lib/utils/home/myprofile.png',
                                                            fit: BoxFit.cover,
                                                          )),
                                          ),
                                        ),
                                      ),
                                    ),
                                    const SizedBox(height: 10),
                                    // Button to deselect or clear the image
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        if (_isEditMode)
                                          IconButton(
                                            icon: const Icon(
                                              Icons.change_circle,
                                              color: Colors.black,
                                              size: 30,
                                            ),
                                            onPressed: () {
                                              // Perform your action here
                                              _pickImage();
                                            },
                                          ),
                                        if (_isEditMode)
                                          IconButton(
                                            icon: const Icon(
                                              Icons.delete,
                                              color: Colors.black,
                                              size: 30,
                                            ),
                                            onPressed: () {
                                              // Perform your action here
                                              _clearImage();
                                            },
                                          ),
                                      ],
                                    ),
                                    // SizedBox(height: screenHeight * 0.04),
                                    // const Text(
                                    //   'User Name',
                                    //   style: TextStyle(
                                    //     fontSize: 15.0,
                                    //     color:
                                    //         Color.fromARGB(255, 111, 111, 111),
                                    //     fontWeight: FontWeight.w100,
                                    //   ),
                                    // ),
                                    // SizedBox(height: verticalSpacingEdit),
                                    // CustomTextField(
                                    //   'User Name',
                                    //   _usernameController,
                                    //   readOnly: !_isEditMode,
                                    // ),
                                    SizedBox(height: verticalSpacing),
                                    RowOfFields(
                                      label1: 'First Name',
                                      controller1: _firstNameController,
                                      label2: 'Last Name',
                                      controller2: _lastNameController,
                                      readOnly: !_isEditMode,
                                      validator1: validatedFirstName,
                                      validator2: validatedLastName,
                                    ),
                                    SizedBox(height: verticalSpacing),
                                    const Text(
                                      'Address',
                                      style: TextStyle(
                                        fontSize: 15.0,
                                        color:
                                            Color.fromARGB(255, 111, 111, 111),
                                        fontWeight: FontWeight.w100,
                                      ),
                                    ),
                                    SizedBox(height: verticalSpacingEdit),
                                    CustomTextField(
                                      'Address',
                                      _addressController,
                                      readOnly: !_isEditMode,
                                      validator: validatedAddress,
                                    ),
                                    SizedBox(height: verticalSpacing),
                                    const Text(
                                      'Date of Birth',
                                      style: TextStyle(
                                        fontSize: 15.0,
                                        color:
                                            Color.fromARGB(255, 111, 111, 111),
                                        fontWeight: FontWeight.w100,
                                      ),
                                    ),
                                    SizedBox(height: verticalSpacingEdit),
                                    GestureDetector(
                                      onTap: _isEditMode
                                          ? () async {
                                              DateTime now = DateTime.now();
                                              DateTime yesterday = now.subtract(
                                                  const Duration(days: 1));
                                              DateTime? pickedDate =
                                                  await showDatePicker(
                                                context: context,
                                                initialDate:
                                                    yesterday, // Default to yesterday
                                                firstDate: DateTime(
                                                    1000), // Allow dates from the year 1000
                                                lastDate:
                                                    yesterday, // Prevents selecting today and future dates
                                                builder: (BuildContext context,
                                                    Widget? child) {
                                                  return Theme(
                                                    data: ThemeData.light()
                                                        .copyWith(
                                                      primaryColor: Colors
                                                          .black, // Color of the header and selected date
                                                      hintColor: Colors
                                                          .black, // Color of the date selection

                                                      dialogBackgroundColor: Colors
                                                          .white, // Background color of the dialog
                                                      buttonTheme:
                                                          const ButtonThemeData(
                                                        buttonColor: Colors
                                                            .black, // Background color of buttons
                                                        textTheme: ButtonTextTheme
                                                            .primary, // Text color of buttons
                                                      ),
                                                      textButtonTheme:
                                                          TextButtonThemeData(
                                                        style: TextButton
                                                            .styleFrom(
                                                          foregroundColor: Colors
                                                              .black, // Color of the 'OK' and 'Cancel' text
                                                        ),
                                                      ),
                                                      colorScheme:
                                                          const ColorScheme
                                                              .light(
                                                              primary:
                                                                  Colors.black),
                                                    ),
                                                    child: child!,
                                                  );
                                                },
                                              );
                                              if (pickedDate != null) {
                                                String formattedDate =
                                                    DateFormat('yyyy-MM-dd')
                                                        .format(pickedDate);
                                                _dobController.text =
                                                    formattedDate;
                                              }
                                            }
                                          : null,
                                      child: Stack(
                                        alignment: Alignment
                                            .centerRight, // Align the icon to the right
                                        children: [
                                          AbsorbPointer(
                                            child: CustomTextField(
                                              'Date of Birth',
                                              _dobController,
                                              readOnly:
                                                  !_isEditMode, // This will prevent manual editing
                                            ),
                                          ),
                                          if (_isEditMode)
                                            const Positioned(
                                              right:
                                                  16.0, // Adjust the position of the icon if necessary
                                              child: Icon(
                                                Icons
                                                    .calendar_month_outlined, // Calendar icon
                                                color: Colors.black,
                                              ),
                                            ),
                                        ],
                                      ),
                                    ),
                                    SizedBox(height: verticalSpacing),
                                    RowOfFields(
                                      label1: 'Phone',
                                      controller1: _phoneController,
                                      label2: 'WhatsApp',
                                      controller2: _whatsappController,
                                      readOnly: !_isEditMode,
                                      validator1: validatedRequiredPhoneNumber,
                                      validator2: validatedOptionalPhoneNumber,
                                      keyboardType: TextInputType.phone,
                                    ),
                                    SizedBox(height: verticalSpacing),
                                    RowOfFields(
                                      label1: 'Country',
                                      controller1: _countryController,
                                      label2: 'City',
                                      controller2: _cityController,
                                      readOnly: !_isEditMode,
                                      validator1: validatedCountry,
                                      validator2: validatedCity,
                                    ),
                                    SizedBox(height: verticalSpacing),
                                    const Text(
                                      'Bio',
                                      style: TextStyle(
                                        fontSize: 15.0,
                                        color:
                                            Color.fromARGB(255, 111, 111, 111),
                                        fontWeight: FontWeight.w100,
                                      ),
                                    ),
                                    SizedBox(height: verticalSpacingEdit),
                                    CustomTextField(
                                      "Bio",
                                      _bioController,
                                      readOnly: !_isEditMode,
                                      validator: null,
                                      keyboardType: TextInputType.text,
                                      maxLength: 200,
                                    ),
                                    // : Container(
                                    //     width: double.infinity,
                                    //     child: Text(
                                    //       _bioController.text.isNotEmpty
                                    //           ? _bioController.text
                                    //           : "Not provided yet",
                                    //       style: TextStyle(
                                    //         color: _bioController
                                    //                 .text.isNotEmpty
                                    //             ? Colors.black
                                    //             : const Color.fromARGB(
                                    //                 255, 111, 110, 110),
                                    //       ),
                                    //     ),
                                    //   ),
                                    SizedBox(height: verticalSpacingEdit),
                                    if (widget.userType == 'sp') ...[
                                      if (_isEditMode)
                                        buildSeparator("Bank Details"),
                                      SizedBox(height: verticalSpacing),
                                      RowOfFields(
                                        label1: 'Bank Name',
                                        controller1: _bankName,
                                        label2: 'Account Number',
                                        controller2: _accountNumber,
                                        readOnly: !_isEditMode,
                                        validator1:
                                            FormValidators.validateBankName,
                                        validator2: FormValidators
                                            .validateAccountNumber,
                                      ),
                                      SizedBox(height: verticalSpacing),
                                      const Text(
                                        'IBAN Number',
                                        style: TextStyle(
                                          fontSize: 15.0,
                                          color: Color.fromARGB(
                                              255, 111, 111, 111),
                                          fontWeight: FontWeight.w100,
                                        ),
                                      ),
                                      SizedBox(height: verticalSpacingEdit),
                                      CustomTextField(
                                        "IBAN Number",
                                        _ibanNumber,
                                        readOnly: !_isEditMode,
                                        validator: null,
                                      ),
                                      // RowOfFields(
                                      //   label1: 'IBAN Number',
                                      //   controller1: _ibanNumber,
                                      //   label2: 'Paypal',
                                      //   controller2: _paypalEmail,
                                      //   readOnly: !_isEditMode,
                                      //   validator1: FormValidators.validateIBAN,
                                      // ),
                                    ] else
                                      ...[],
                                    SizedBox(height: verticalSpacing),
                                    if (_isEditMode)
                                      SizedBox(
                                        width: screenWidth * 0.96,
                                        child: ElevatedButton(
                                          onPressed: () async {
                                            setState(() {
                                              if (_formKey.currentState!
                                                  .validate()) {
                                                _isEditMode = !_isEditMode;
                                              }
                                            });
                                            //  setState(() {

                                            //     _isEditMode = !_isEditMode;

                                            // });
                                          },
                                          style: ElevatedButton.styleFrom(
                                            backgroundColor: Colors.black,
                                            shape: RoundedRectangleBorder(
                                              borderRadius:
                                                  BorderRadius.circular(12),
                                            ),
                                          ),
                                          child: const Padding(
                                            padding: EdgeInsets.symmetric(
                                                vertical: 16),
                                            child: Text(
                                              'Confirm',
                                              style: TextStyle(
                                                  fontSize: 16,
                                                  color: Colors.white),
                                            ),
                                          ),
                                        ),
                                      ),
                                    if (!_isEditMode)
                                      SizedBox(
                                        width: screenWidth * 0.96,
                                        child: ElevatedButton(
                                          onPressed: isLoading
                                              ? null
                                              : () async {
                                                  setState(() {
                                                    isLoading =
                                                        true; // Start loading
                                                  });

                                                  // final username =
                                                  //     _usernameController.text;
                                                  final firstName =
                                                      _firstNameController.text;
                                                  final lastName =
                                                      _lastNameController.text;
                                                  final address =
                                                      _addressController.text;
                                                  final dob =
                                                      _dobController.text;
                                                  final phone =
                                                      _phoneController.text;
                                                  final whatsapp =
                                                      _whatsappController.text;
                                                  final country =
                                                      _countryController.text;
                                                  final city =
                                                      _cityController.text;
                                                  final bio =
                                                      _bioController.text;
                                                  final userType =
                                                      widget.userType;
                                                  final profilePictureURL =
                                                      widget.profilePictureURL;
                                                  final accountNumber =
                                                      _accountNumber.text;
                                                  final ibanNumber =
                                                      _ibanNumber.text;
                                                  final paypalEmail =
                                                      _paypalEmail.text;
                                                  final bankName =
                                                      _bankName.text;

                                                  try {
                                                    await registerViewModel
                                                        .detailSignUp(
                                                      // username,
                                                      firstName,
                                                      lastName,
                                                      address,
                                                      dob,
                                                      phone,
                                                      whatsapp,
                                                      country,
                                                      city,
                                                      bio,
                                                      userType,
                                                      profilePictureURL,
                                                      accountNumber,
                                                      ibanNumber,
                                                      paypalEmail,
                                                      bankName,
                                                    );

                                                    if (!mounted) return;

                                                    if (registerViewModel
                                                            .authDetailResponse !=
                                                        null) {
                                                      Navigator.pushReplacement(
                                                        context,
                                                        MaterialPageRoute(
                                                          builder: (context) =>
                                                              HomePage(
                                                            userType:
                                                                registerViewModel
                                                                    .authDetailResponse!
                                                                    .role,
                                                            loginBoth:
                                                                registerViewModel
                                                                    .authDetailResponse!
                                                                    .role,
                                                          ),
                                                        ),
                                                      );
                                                      ToastNotification
                                                          .showSuccessToast(
                                                        context,
                                                        "Registered Successfully",
                                                      );
                                                    } else {
                                                      print("failed");
                                                      ToastNotification
                                                          .showErrorToast(
                                                        context,
                                                        "Register user failed",
                                                      );
                                                    }
                                                  } catch (e) {
                                                    ToastNotification
                                                        .showErrorToast(
                                                      context,
                                                      "An error occurred during registration.",
                                                    );
                                                  } finally {
                                                    setState(() {
                                                      isLoading =
                                                          false; // Stop loading
                                                    });
                                                  }
                                                },
                                          style: ElevatedButton.styleFrom(
                                            backgroundColor: Colors.black,
                                            shape: RoundedRectangleBorder(
                                              borderRadius:
                                                  BorderRadius.circular(12),
                                            ),
                                          ),
                                          child: Padding(
                                            padding: const EdgeInsets.symmetric(
                                                vertical: 16),
                                            child: isLoading
                                                ? const SizedBox(
                                                    height: 16,
                                                    width: 16,
                                                    child:
                                                        CircularProgressIndicator(
                                                      color: Colors.white,
                                                      strokeWidth: 2.0,
                                                    ),
                                                  )
                                                : const Text(
                                                    'Save',
                                                    style: TextStyle(
                                                        fontSize: 16,
                                                        color: Colors.white),
                                                  ),
                                          ),
                                        ),
                                      ),
                                    if (!_isEditMode)
                                      SizedBox(height: (verticalSpacing / 2)),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                )
              ],
            );
          },
        ),
      ),
    );
  }
}
