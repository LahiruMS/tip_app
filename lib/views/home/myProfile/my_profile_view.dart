import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';
import 'package:tipapp/validators/form_validations.dart';
import 'package:tipapp/viewModels/myProfile/view_profile_view_model.dart';
import 'package:tipapp/viewModels/register/register_view_model.dart';
import 'package:tipapp/viewModels/upload/url_upload_view_model.dart';
import 'package:tipapp/widgets/dateSelector/my_profile_date.dart';
import 'package:tipapp/widgets/errorBarSnack/notification_pop.dart';
import 'package:tipapp/widgets/log_with_text.dart';
import 'package:tipapp/widgets/logout-confirmation.dart';
import 'package:tipapp/widgets/myProfile/devider.dart';
import 'package:tipapp/widgets/myProfile/row_of_fields_widget.dart';
import 'package:tipapp/widgets/myProfile/text_field_widget.dart';

class MyProfileViewPage extends StatefulWidget {
  final String userRole;
  MyProfileViewPage({super.key, required this.userRole});

  @override
  _MyProfileViewPageState createState() => _MyProfileViewPageState();
}

class _MyProfileViewPageState extends State<MyProfileViewPage> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  late Map<String, TextEditingController> _controllers;
  bool _isEditMode = false;
  File? _image; // Store the locally selected image
  String? _uploadedProfilePictureUrl;
  // bool _isNewCardSelected = false;

  @override
  void initState() {
    super.initState();
    _controllers = {
      // 'userName': TextEditingController(),
      'firstName': TextEditingController(),
      'lastName': TextEditingController(),
      'email': TextEditingController(),
      'address': TextEditingController(),
      'dob': TextEditingController(),
      'bio': TextEditingController(),
      'phone': TextEditingController(),
      'whatsApp': TextEditingController(),
      'country': TextEditingController(),
      'city': TextEditingController(),
      'cardDetails': TextEditingController(),
      'paypalEmail': TextEditingController(),
      'bankName': TextEditingController(),
      'accountNumber': TextEditingController(),
      'ibanNumber': TextEditingController(),
    };

    WidgetsBinding.instance.addPostFrameCallback((_) {
      final profileViewModel =
          Provider.of<ProfileViewModel>(context, listen: false);
      profileViewModel.fetchUserDetails().then((_) {
        if (profileViewModel.errorMessage != null) {
          // Handle error (e.g., show a snackbar or dialog)
          ToastNotification.showErrorToast(
              context, "Failed to load user details");
        } else {
          _updateControllers(profileViewModel);
        }
      }).catchError((error) {
        // Handle any other errors
        if (kDebugMode) {
          print(error);
        }
      });
    });
  }

  void _updateControllers(ProfileViewModel profileViewModel) {
    final user = profileViewModel.user;
    if (user != null) {
      setState(() {
        // _controllers['userName']!.text = user.username;
        _controllers['firstName']!.text = user.firstName;
        _controllers['lastName']!.text = user.lastName;
        _controllers['email']!.text = user.email;
        _controllers['address']!.text = user.address;
        _controllers['dob']!.text = user.dateOfBirth;
        _controllers['bio']!.text = user.bio;
        _controllers['phone']!.text = user.phone;
        _controllers['whatsApp']!.text = user.whatsapp;
        _controllers['country']!.text = user.country;
        _controllers['city']!.text = user.city;
        // _controllers['cardDetails']!.text = user.cardDetails!;
        _controllers['paypalEmail']!.text =
            user.paypal; // Placeholder or fetched data
        if (user.bankDetails != null) {
          _controllers['bankName']?.text = user.bankDetails!.bankName;
          _controllers['accountNumber']?.text = user.bankDetails!.accountNumber;
          _controllers['ibanNumber']?.text = user.bankDetails!.routingNumber;
        }
      });
    }
  }

  void _onSave() {
    final profileViewModel =
        Provider.of<ProfileViewModel>(context, listen: false);
    final updatedDetails = {
      // "Username": _controllers['userName']!.text,
      "FirstName": _controllers['firstName']!.text,
      "LastName": _controllers['lastName']!.text,
      "Address": _controllers['address']!.text,
      "Country": _controllers['country']!.text,
      "City": _controllers['city']!.text,
      "Bio": _controllers['bio']!.text,
      "DateOfBirth": _controllers['dob']!.text,
      "Phone": _controllers['phone']!.text,
      "Whatsapp": _controllers['whatsApp']!.text,
      "ProfilePictureURL": _uploadedProfilePictureUrl ??
          profileViewModel.user?.profilePictureURL,
      "accountNumber": _controllers['accountNumber']!.text,
      "bankName": _controllers['bankName']!.text,
      "ibanNumber": _controllers['ibanNumber']!.text,
      "Paypal": _controllers['paypalEmail']!.text,
    };

    try {
      profileViewModel.updateUserDetails(updatedDetails).then((_) {
        if (profileViewModel.errorMessage == null) {
          setState(() {
            _isEditMode = false;
            _updateControllers(profileViewModel);
          });

          ToastNotification.showSuccessToast(
              context, "Profile updated successfully");
        } else {
          var error = profileViewModel.errorMessage ?? 'Unknown error occurred';
          ToastNotification.showErrorToast(
              context, "Failed to update profile: $error");
        }
      }).catchError((error, StackTrace) {
        print('Update failed: $error');
        print('Update failed: $StackTrace');
        ToastNotification.showErrorToast(
            context, "An unexpected error occurred: $error");
      });
    } catch (error) {
      print('Exception caught: $error');
      ToastNotification.showErrorToast(
          context, "An error occurred during the save process: $error");
    }
  }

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
  void dispose() {
    for (var controller in _controllers.values) {
      controller.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;
    final verticalSpacingMapOne = screenHeight * 0.03;
    final verticalSpacingMapTwo = screenHeight * 0.02;
    final verticalSpacingEdit = screenHeight * 0.005;
    final buttonWidth = screenWidth * 0.96;
    const double imageSize = 0.14; // You can adjust this percentage as needed
    final verticalSpacing =
        _isEditMode ? verticalSpacingMapTwo : verticalSpacingMapOne;

    return Scaffold(
      appBar: AppBar(
        forceMaterialTransparency: true,
        actions: [
          if (!_isEditMode)
            TextButton(
              onPressed: () {
                setState(() {
                  _isEditMode = !_isEditMode;
                });
              },
              child: const Text(
                'Edit',
                style: TextStyle(
                  fontSize: 20.0,
                  color: Colors.black,
                ),
              ),
            ),
        ],
      ),
      body: Consumer<ProfileViewModel>(
        builder: (context, profileViewModel, child) {
          final profilePictureURL = profileViewModel.user?.profilePictureURL;
          if (profileViewModel.isLoading) {
            return const Center(
              child: CircularProgressIndicator(
                valueColor: AlwaysStoppedAnimation<Color>(Colors.black),
              ),
            );
          }

          return SafeArea(
            child: Padding(
              padding: EdgeInsets.all(0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Center(
                    child: LogoWithText(),
                  ),
                  SizedBox(height: screenHeight * 0.02),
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
                  Expanded(
                    child: Container(
                      decoration: BoxDecoration(
                        color: _isEditMode ? Colors.white : Colors.transparent,
                        borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(screenWidth * 0.05),
                          topRight: Radius.circular(screenWidth * 0.05),
                        ),
                      ),
                      child: SingleChildScrollView(
                        child: Padding(
                          padding: EdgeInsets.only(
                            bottom:
                                verticalSpacingMapOne, // You can adjust these based on your requirement
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Center(
                                  child: Padding(
                                padding: EdgeInsets.only(
                                  top: screenHeight * 0.01,
                                  bottom: screenHeight * 0.01,
                                ),
                                child: GestureDetector(
                                  onTap: _isEditMode ? _pickImage : null,
                                  child: SizedBox(
                                    height: screenHeight * imageSize,
                                    width: screenHeight * imageSize,
                                    child: ClipRRect(
                                      borderRadius: BorderRadius.circular(10.0),
                                      child: _image != null
                                          ? Image.file(
                                              _image!,
                                              fit: BoxFit.cover,
                                            )
                                          : profilePictureURL != null
                                              ? Image.network(
                                                  profilePictureURL,
                                                  fit: BoxFit.cover,
                                                  errorBuilder: (context, error,
                                                      stackTrace) {
                                                    return Image.asset(
                                                      'lib/utils/home/myprofile.png',
                                                      fit: BoxFit.cover,
                                                    );
                                                  },
                                                )
                                              : Image.asset(
                                                  'lib/utils/home/myprofile.png',
                                                  fit: BoxFit.cover,
                                                ),
                                    ),
                                  ),
                                ),
                              )),
                              SizedBox(height: screenHeight * 0.04),
                              Padding(
                                padding: EdgeInsets.symmetric(
                                    horizontal: screenWidth * 0.05),
                                child: Form(
                                  key: _formKey,
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      RowOfFields(
                                        label1: 'First Name',
                                        controller1: _controllers['firstName']!,
                                        label2: 'Last Name',
                                        controller2: _controllers['lastName']!,
                                        readOnly: !_isEditMode,
                                        validator1: validatedFirstName,
                                        validator2: validatedLastName,
                                      ),
                                      SizedBox(height: verticalSpacing),
                                      const Text(
                                        'Email',
                                        style: TextStyle(
                                          fontSize: 15.0,
                                          color: Color.fromARGB(
                                              255, 111, 111, 111),
                                          fontWeight: FontWeight.w100,
                                        ),
                                      ),
                                      SizedBox(height: verticalSpacingEdit),
                                      CustomTextField(
                                        'Email',
                                        _controllers['email']!,
                                        readOnly: !_isEditMode,
                                      ),
                                      SizedBox(height: verticalSpacing),
                                      const Text(
                                        'Address',
                                        style: TextStyle(
                                          fontSize: 15.0,
                                          color: Color.fromARGB(
                                              255, 111, 111, 111),
                                          fontWeight: FontWeight.w100,
                                        ),
                                      ),
                                      SizedBox(height: verticalSpacingEdit),
                                      CustomTextField(
                                        'Address',
                                        _controllers['address']!,
                                        readOnly: !_isEditMode,
                                        validator: validatedAddress,
                                      ),
                                      SizedBox(height: verticalSpacing),
                                      const Text(
                                        'Date of Birth',
                                        style: TextStyle(
                                          fontSize: 15.0,
                                          color: Color.fromARGB(
                                              255, 111, 111, 111),
                                          fontWeight: FontWeight.w100,
                                        ),
                                      ),
                                      SizedBox(height: verticalSpacingEdit),
                                      DatePickerField(
                                        controller: _controllers['dob']!,
                                        labelText: 'Date of Birth',
                                        readOnly:
                                            !_isEditMode, // Pass the edit mode state here
                                      ),

                                      // CustomTextField(
                                      //   'Date of Birth',
                                      //   _controllers['dob']!,
                                      //   readOnly: !_isEditMode,
                                      // ),
                                      SizedBox(height: verticalSpacing),
                                      const Text(
                                        'Bio',
                                        style: TextStyle(
                                          fontSize: 15.0,
                                          color: Color.fromARGB(
                                              255, 111, 111, 111),
                                          fontWeight: FontWeight.w100,
                                        ),
                                      ),
                                      SizedBox(height: verticalSpacingEdit),
                                      CustomTextField(
                                        "Bio",
                                        _controllers['bio']!,
                                        readOnly:
                                            !_isEditMode, // Set to true for read-only mode
                                        validator: null,
                                        keyboardType: TextInputType.text,
                                        maxLength: 200,
                                      ),
                                      SizedBox(height: verticalSpacing),
                                      RowOfFields(
                                        label1: 'Phone',
                                        controller1: _controllers['phone']!,
                                        label2: 'WhatsApp',
                                        controller2: _controllers['whatsApp']!,
                                        readOnly: !_isEditMode,
                                        validator1:
                                            validatedRequiredPhoneNumber,
                                        validator2:
                                            validatedOptionalPhoneNumber,
                                        keyboardType: TextInputType.phone,
                                      ),
                                      SizedBox(height: verticalSpacing),
                                      RowOfFields(
                                        label1: 'Country',
                                        controller1: _controllers['country']!,
                                        label2: 'City',
                                        controller2: _controllers['city']!,
                                        readOnly: !_isEditMode,
                                        validator1: validatedCountry,
                                        validator2: validatedCity,
                                      ),

                                      // Row(
                                      //   children: [
                                      //     Expanded(
                                      //       child: Column(
                                      //         crossAxisAlignment: CrossAxisAlignment.start,
                                      //         children: [
                                      //           const Text(
                                      //             'Card Details',
                                      //             style: TextStyle(
                                      //               fontSize: 15.0,
                                      //               fontWeight: FontWeight.w400,
                                      //             ),
                                      //           ),
                                      //           SizedBox(height: verticalSpacingEdit),
                                      //           Row(
                                      //             children: [
                                      //               GestureDetector(
                                      //                 onTap: () {
                                      //                   setState(() {
                                      //                     _isNewCardSelected = !_isNewCardSelected;
                                      //                   });
                                      //                 },
                                      //                 child: Container(
                                      //                   width: 24,
                                      //                   height: 24,
                                      //                   decoration: BoxDecoration(
                                      //                     shape: BoxShape.circle,
                                      //                     border: Border.all(
                                      //                       color: Colors.grey,
                                      //                       width: 2,
                                      //                     ),
                                      //                     color: _isNewCardSelected ? Colors.blue : Colors.transparent,
                                      //                   ),
                                      //                   child: _isNewCardSelected
                                      //                       ? const Icon(
                                      //                           Icons.check,
                                      //                           color: Colors.white,
                                      //                           size: 16,
                                      //                         )
                                      //                       : null,
                                      //                 ),
                                      //               ),
                                      //               SizedBox(width: screenWidth * 0.02),
                                      //               const Text(
                                      //                 'New Card',
                                      //                 style: TextStyle(
                                      //                   fontSize: 15.0,
                                      //                   fontWeight: FontWeight.w400,
                                      //                 ),
                                      //               ),
                                      //             ],
                                      //           ),
                                      //           if (_isNewCardSelected) ...[
                                      //             CardDetailsInput(
                                      //               cardHolderNameController: _controllers['cardHolderName']!,
                                      //               cardNumberController: _controllers['cardNumber']!,
                                      //               expiryDateController: _controllers['expiryDate']!,
                                      //               cvvController: _controllers['cvv']!,
                                      //               cardNicknameController: _controllers['cardNickname']!,
                                      //             ),
                                      //           ]
                                      //         ],
                                      //       ),
                                      //     ),
                                      //     SizedBox(width: screenWidth * 0.02),
                                      //     Expanded(
                                      //       child: Column(
                                      //         crossAxisAlignment: CrossAxisAlignment.start,
                                      //         children: [
                                      //           const Text(
                                      //             'PayPal Email',
                                      //             style: TextStyle(
                                      //               fontSize: 15.0,
                                      //               fontWeight: FontWeight.w400,
                                      //             ),
                                      //           ),
                                      //           SizedBox(height: verticalSpacingEdit),
                                      //           CustomTextField(
                                      //             'PayPal Email',
                                      //             _controllers['paypalEmail']!,
                                      //             readOnly: !_isEditMode,
                                      //           ),
                                      //         ],
                                      //       ),
                                      //     ),
                                      //   ],
                                      // ),
                                      if (widget.userRole == 'sp') ...[
                                        SizedBox(height: verticalSpacingEdit),
                                        // if (_isEditMode)
                                        buildSeparator("Bank Details"),
                                        SizedBox(height: verticalSpacing),
                                        RowOfFields(
                                          label1: 'Bank Name',
                                          controller1:
                                              _controllers['bankName']!,
                                          label2: 'Account Number',
                                          controller2:
                                              _controllers['accountNumber']!,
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
                                          _controllers['ibanNumber']!,
                                          readOnly: !_isEditMode,
                                          validator: null,
                                        ),
                                        // RowOfFields(
                                        //   label1: 'IBAN Number',
                                        //   controller1:
                                        //       _controllers['ibanNumber']!,
                                        //   label2: 'Paypal',
                                        //   controller2:
                                        //       _controllers['paypalEmail']!,
                                        //   readOnly: !_isEditMode,
                                        //   validator1:
                                        //       FormValidators.validateIBAN,
                                        // ),
                                      ] else ...[
                                        // if (_isEditMode)
                                        // SizedBox(height: verticalSpacing),
                                        // buildSeparator("Payment Details"),
                                        // RowOfFields(
                                        //   // label1: 'Card Details',
                                        //   // controller1:
                                        //   //     _controllers['cardDetails']!,
                                        //   label2: 'Paypal',
                                        //   controller2:
                                        //       _controllers['paypalEmail']!,
                                        //   readOnly: !_isEditMode,
                                        // ),
                                        // const Text(
                                        //   'Paypal',
                                        //   style: TextStyle(
                                        //     fontSize: 15.0,
                                        //     color: Color.fromARGB(
                                        //         255, 111, 111, 111),
                                        //     fontWeight: FontWeight.w100,
                                        //   ),
                                        // ),
                                        // SizedBox(height: verticalSpacingEdit),
                                        // CustomTextField(
                                        //   'Paypal',
                                        //   _controllers['paypalEmail']!,
                                        //   readOnly: !_isEditMode,
                                        // ),
                                      ],
                                      SizedBox(height: verticalSpacing),
                                      SizedBox(
                                        width: buttonWidth,
                                        child: ElevatedButton(
                                          onPressed: () {
                                            if (_isEditMode) {
                                              // Perform update logic here

                                              // setState(() {
                                              //   _isEditMode = false;
                                              // });

                                              setState(() {
                                                if (_formKey.currentState!
                                                    .validate()) {
                                                  _onSave();
                                                  _isEditMode = false;
                                                }
                                              });
                                            } else {
                                              SignOutDialog.show(context);
                                            }
                                          },
                                          style: ElevatedButton.styleFrom(
                                            backgroundColor:
                                                const Color.fromARGB(
                                                    255, 0, 0, 0),
                                            shape: RoundedRectangleBorder(
                                              borderRadius:
                                                  BorderRadius.circular(12),
                                            ),
                                          ),
                                          child: Padding(
                                            padding: const EdgeInsets.symmetric(
                                                vertical: 16),
                                            child: Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.center,
                                              children: [
                                                Text(
                                                  _isEditMode
                                                      ? 'Update'
                                                      : 'Sign Out',
                                                  style: const TextStyle(
                                                      fontSize: 16,
                                                      color: Colors.white),
                                                ),
                                                SizedBox(
                                                    width: screenWidth * 0.01),
                                                if (!_isEditMode)
                                                  const Icon(
                                                    Icons.logout_rounded,
                                                    color: Colors.white,
                                                  ),
                                              ],
                                            ),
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
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
