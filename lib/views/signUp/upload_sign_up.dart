import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';
import 'package:tipapp/viewModels/register/register_view_model.dart';
import 'package:tipapp/viewModels/upload/url_upload_view_model.dart';
import 'package:tipapp/views/signUp/bank_information.dart';
import 'package:tipapp/views/signUp/signup_review.dart';
import 'package:tipapp/widgets/dateSelector/date_selector.dart';
import 'package:tipapp/widgets/errorBarSnack/notification_pop.dart';
import 'package:tipapp/widgets/log_with_text.dart';

class SignUpImagePage extends StatefulWidget {
  final String userType;
  const SignUpImagePage({super.key, required this.userType});

  @override
  _SignUpImageState createState() => _SignUpImageState();
}

class _SignUpImageState extends State<SignUpImagePage> {
  final _formKey = GlobalKey<FormState>();
  // final _usernameController = TextEditingController();
  final _firstNameController = TextEditingController();
  final _lastNameController = TextEditingController();
  final _addressController = TextEditingController();
  final _dobController = TextEditingController();
  final _phoneController = TextEditingController();
  final _whatsappController = TextEditingController();
  final _countryController = TextEditingController();
  final _cityController = TextEditingController();
  final _bioController = TextEditingController();
  File? _image;
  bool _isChecked = false;
  bool _isPhoneNumberEntered = false;
  String _previousPhoneNumber = '';

  @override
  void initState() {
    super.initState();
    _phoneController.addListener(() {
      setState(() {
        // Check if phone number is entered
        _isPhoneNumberEntered = _phoneController.text.isNotEmpty ||
            (_phoneController.text.isNotEmpty &&
                _previousPhoneNumber != _phoneController.text);

        if (_isChecked && _isPhoneNumberEntered) {
          _isChecked = false; // Uncheck the checkbox, but don't clear WhatsApp
        }

        _previousPhoneNumber = _phoneController.text;
      });
    });
  }

  @override
  void dispose() {
    // Dispose the controllers when the widget is destroyed
    _phoneController.dispose();
    _whatsappController.dispose();
    super.dispose();
  }

  void _clearImage() {
    setState(() {
      _image = null; // Clear the selected image
    });
  }

  Future<void> _pickImage() async {
    final picker = ImagePicker();
    final pickedFile = await picker.pickImage(source: ImageSource.gallery);

    if (pickedFile != null) {
      final file = File(pickedFile.path);
      final fileSize = file.lengthSync(); // Get the file size in bytes

      // Validate image size: between 64 KB and 2 MB
      // if (fileSize < 64 * 1024 || fileSize > 2 * 1024 * 1024) {
      //   ToastNotification.showErrorToast(
      //       context, "Image size must be between 64 KB and 2 MB");
      //   return; // Exit the function if size is invalid
      // }

      // Get the image dimensions
      final decodedImage = await decodeImageFromList(file.readAsBytesSync());
      final imageWidth = decodedImage.width;
      final imageHeight = decodedImage.height;

      // Calculate the aspect ratio
      final aspectRatio = imageWidth / imageHeight;

      if (!(aspectRatio == 1 ||
          aspectRatio == (3 / 4) ||
          aspectRatio == (4 / 3))) {
        // Show an error message if the image is not square
        ToastNotification.showErrorToast(context,
            'Please select an image with a 1:1, 3:4, or 4:3 aspect ratio.');
        return;
      }

      setState(() {
        _image = file;
      });

      final uploadViewModel =
          Provider.of<UploadViewModel>(context, listen: false);
      await uploadViewModel.uploadFile(_image!.path);

      if (uploadViewModel.uploadResponse == null) {
        ToastNotification.showErrorToast(context, "Image upload failed");
      }
    } else {
      ToastNotification.showErrorToast(context, "No image selected");
    }
  }

  InputDecoration _buildInputDecoration(String labelText, IconData? iconData) {
    return InputDecoration(
      labelText: labelText,
      labelStyle: const TextStyle(color: Color.fromARGB(255, 150, 145, 145)),
      floatingLabelBehavior: FloatingLabelBehavior.never,
      prefixIcon: iconData != null
          ? Icon(
              iconData,
              color: const Color.fromARGB(255, 150, 145, 145),
              size: 20,
            )
          : null,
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
          resizeToAvoidBottomInset: true,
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
                    SizedBox(height: screenHeight * 0.04),
                    const Text(
                      'Registration',
                      style: TextStyle(
                        fontSize: 20.0,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Expanded(
                      child: SingleChildScrollView(
                        child: Padding(
                          padding: EdgeInsets.symmetric(
                              horizontal: screenWidth * 0.05),
                          child: Form(
                            key: _formKey,
                            autovalidateMode:
                                AutovalidateMode.onUserInteraction,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: <Widget>[
                                SizedBox(height: screenHeight * 0.02),
                                Center(
                                  child: GestureDetector(
                                    onTap: _pickImage,
                                    child: SizedBox(
                                      width: screenWidth * 0.96,
                                      height: _image == null
                                          ? screenWidth * 0.4
                                          : screenWidth * 0.75,
                                      child: Card(
                                        color: const Color.fromARGB(
                                            255, 255, 255, 255),
                                        // elevation: 2,
                                        shape: RoundedRectangleBorder(
                                          borderRadius:
                                              BorderRadius.circular(10),
                                        ),
                                        child: Padding(
                                          padding: const EdgeInsets.all(16.0),
                                          child: Column(
                                            mainAxisAlignment:
                                                MainAxisAlignment.center,
                                            children: <Widget>[
                                              _image == null
                                                  ? const Column(
                                                      children: [
                                                        Icon(
                                                            Icons
                                                                .camera_alt_outlined,
                                                            size: 40,
                                                            color:
                                                                Color.fromARGB(
                                                                    255,
                                                                    219,
                                                                    212,
                                                                    212)),
                                                        SizedBox(height: 10),
                                                        Text(
                                                          'Upload Picture',
                                                          style: TextStyle(
                                                            fontWeight:
                                                                FontWeight.bold,
                                                          ),
                                                        ),
                                                      ],
                                                    )
                                                  : LayoutBuilder(
                                                      builder: (context,
                                                          constraints) {
                                                        return Image.file(
                                                          _image!,
                                                          height: constraints
                                                                  .maxWidth *
                                                              0.5, // You can adjust this factor for the height
                                                          width: constraints
                                                                  .maxWidth *
                                                              0.5, // 50% of the available width
                                                          fit: BoxFit.contain,
                                                        );
                                                      },
                                                    ),
                                              const SizedBox(height: 10),
                                              // Button to deselect or clear the image
                                              Row(
                                                mainAxisAlignment:
                                                    MainAxisAlignment.center,
                                                children: [
                                                  if (_image != null)
                                                    const Icon(
                                                      Icons.change_circle,
                                                      color: Colors.black,
                                                      size: 30,
                                                    ),
                                                  if (_image != null)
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
                                            ],
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                                // SizedBox(height: screenHeight * 0.02),
                                // TextFormField(
                                //   controller: _usernameController,
                                //   decoration:
                                //       _buildInputDecoration('Username', null),
                                //   validator: validatedUsername,
                                //   textCapitalization:
                                //       TextCapitalization.sentences,
                                //   inputFormatters: [
                                //     FilteringTextInputFormatter.deny(
                                //         RegExp(r'\s')), // Blocks spaces
                                //   ],
                                // ),
                                SizedBox(height: screenHeight * 0.02),
                                Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Expanded(
                                      child: TextFormField(
                                        controller: _firstNameController,
                                        decoration: _buildInputDecoration(
                                            'First Name', null),
                                        validator: validatedFirstName,
                                        textCapitalization:
                                            TextCapitalization.sentences,
                                      ),
                                    ),
                                    SizedBox(width: screenWidth * 0.02),
                                    Expanded(
                                      child: TextFormField(
                                        controller: _lastNameController,
                                        decoration: _buildInputDecoration(
                                            'Last Name', null),
                                        validator: validatedLastName,
                                        textCapitalization:
                                            TextCapitalization.sentences,
                                      ),
                                    ),
                                  ],
                                ),
                                SizedBox(height: screenHeight * 0.02),
                                TextFormField(
                                  controller: _addressController,
                                  decoration: _buildInputDecoration(
                                      'Address', Icons.location_on),
                                  validator: validatedAddress,
                                  textCapitalization:
                                      TextCapitalization.sentences,
                                ),
                                SizedBox(height: screenHeight * 0.02),
                                DatePickerField(
                                  controller: _dobController,
                                  labelText: 'Date of Birth',
                                  icon: Icons.calendar_month,
                                ),
                                SizedBox(height: screenHeight * 0.02),
                                TextFormField(
                                  controller: _phoneController,
                                  decoration: _buildInputDecoration(
                                      'Phone', Icons.phone),
                                  validator: validatedRequiredPhoneNumber,
                                  keyboardType: TextInputType.phone,
                                  inputFormatters: [
                                    FilteringTextInputFormatter.allow(RegExp(
                                        r'[0-9\s\-\+\(\)]')), // Allows valid characters
                                  ],
                                ),
                                SizedBox(height: screenHeight * 0.02),
                                TextFormField(
                                  controller: _whatsappController,
                                  decoration: _buildInputDecoration(
                                      'WhatsApp', FontAwesomeIcons.whatsapp),
                                  validator: validatedOptionalPhoneNumber,
                                  enabled: !_isChecked,
                                  keyboardType: TextInputType.phone,
                                  inputFormatters: [
                                    FilteringTextInputFormatter.allow(RegExp(
                                        r'[0-9\s\-\+\(\)]')), // Allows valid characters
                                  ],
                                ),
                                SizedBox(height: screenHeight * 0.01),
                                Align(
                                  alignment: Alignment.centerLeft,
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Checkbox(
                                        value: _isChecked,
                                        onChanged: _isPhoneNumberEntered
                                            ? (bool? value) {
                                                setState(() {
                                                  _isChecked = value ?? false;
                                                  // If checked and phone number exists, replace WhatsApp field with phone number
                                                  if (_isChecked) {
                                                    _whatsappController.text =
                                                        _phoneController.text;
                                                  }
                                                });
                                              }
                                            : null, // Disable if phone number is not entered
                                        activeColor:
                                            const Color.fromARGB(255, 0, 0, 0),
                                      ),
                                      const Text(
                                        'Use same number',
                                        style: TextStyle(
                                          fontSize: 16,
                                          color: Colors.black38,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                SizedBox(height: screenHeight * 0.01),
                                Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Expanded(
                                      child: TextFormField(
                                        controller: _countryController,
                                        decoration: _buildInputDecoration(
                                            'Country',
                                            FontAwesomeIcons.globeAmericas),
                                        validator: validatedCountry,
                                        textCapitalization:
                                            TextCapitalization.sentences,
                                      ),
                                    ),
                                    SizedBox(width: screenWidth * 0.02),
                                    Expanded(
                                      child: TextFormField(
                                        controller: _cityController,
                                        decoration: _buildInputDecoration(
                                            'City', FontAwesomeIcons.city),
                                        validator: validatedCity,
                                        textCapitalization:
                                            TextCapitalization.sentences,
                                      ),
                                    ),
                                  ],
                                ),
                                SizedBox(height: screenHeight * 0.02),
                                TextFormField(
                                  controller: _bioController,
                                  decoration: _buildInputDecoration(
                                      'Bio', FontAwesomeIcons.user),
                                  textCapitalization:
                                      TextCapitalization.sentences,
                                  maxLength: 200,
                                ),
                                SizedBox(height: screenHeight * 0.02),
                                Center(
                                  child: SizedBox(
                                    width: buttonWidth,
                                    child: ElevatedButton(
                                      onPressed: () async {
                                        if (_formKey.currentState!.validate()) {
                                          // final username =
                                          //     _usernameController.text;
                                          final firstName =
                                              _firstNameController.text;
                                          final lastName =
                                              _lastNameController.text;
                                          final address =
                                              _addressController.text;
                                          final dob = _dobController.text;
                                          final phone = _phoneController.text;
                                          final whatsapp =
                                              _whatsappController.text;
                                          final country =
                                              _countryController.text;
                                          final city = _cityController.text;
                                          final bio = _bioController.text;
                                          final userType = widget.userType;
                                          final uploadViewModel =
                                              Provider.of<UploadViewModel>(
                                                  context,
                                                  listen: false);
                                          final String profilePictureURL =
                                              uploadViewModel.uploadResponse
                                                      ?.fileUrl ??
                                                  '';

                                          if (userType == "sp") {
                                            Navigator.pushReplacement(
                                              context,
                                              MaterialPageRoute(
                                                  builder: (context) =>
                                                      BankInformationPage(
                                                        // username: username,
                                                        firstName: firstName,
                                                        lastName: lastName,
                                                        address: address,
                                                        dob: dob,
                                                        phone: phone,
                                                        whatsapp: whatsapp,
                                                        country: country,
                                                        city: city,
                                                        bio: bio,
                                                        userType: userType,
                                                        profilePictureURL:
                                                            profilePictureURL,
                                                      )),
                                            );
                                          } else {
                                            Navigator.pushReplacement(
                                              context,
                                              MaterialPageRoute(
                                                  builder: (context) =>
                                                      SignUpProfileViewPage(
                                                        // username: username,
                                                        firstName: firstName,
                                                        lastName: lastName,
                                                        address: address,
                                                        dob: dob,
                                                        phone: phone,
                                                        whatsapp: whatsapp,
                                                        country: country,
                                                        city: city,
                                                        bio: bio,
                                                        userType: userType,
                                                        profilePictureURL:
                                                            profilePictureURL,
                                                      )),
                                            );
                                          }

                                          // if (_formKey.currentState!.validate()) {
                                          //   _formKey.currentState!.save();

                                          //   final username =
                                          //       _usernameController.text;
                                          //   final firstName =
                                          //       _firstNameController.text;
                                          //   final lastName =
                                          //       _lastNameController.text;
                                          //   final address =
                                          //       _addressController.text;
                                          //   final dob = _dobController.text;
                                          //   final phone = _phoneController.text;
                                          //   final whatsapp =
                                          //       _whatsappController.text;
                                          //   final country =
                                          //       _countryController.text;
                                          //   final city = _cityController.text;
                                          //   final bio = _bioController.text;
                                          //   final userType = widget.userType;
                                          //   final profilePictureURL =
                                          //       widget.userType;

                                          //   if (kDebugMode) {
                                          //     print(
                                          //         'Username: $username, First Name: $firstName');
                                          //   }

                                          //   try {
                                          //     await registerViewModel
                                          //         .detailSignUp(
                                          //             username,
                                          //             firstName,
                                          //             lastName,
                                          //             address,
                                          //             dob,
                                          //             phone,
                                          //             whatsapp,
                                          //             country,
                                          //             city,
                                          //             bio,
                                          //             userType,
                                          //             profilePictureURL);

                                          //     if (!mounted) return;

                                          //     if (registerViewModel
                                          //             .authDetailResponse !=
                                          //         null) {
                                          //       if (kDebugMode) {
                                          //         print(registerViewModel
                                          //             .authDetailResponse);
                                          //       }
                                          //       Navigator.pushReplacement(
                                          //         context,
                                          //         MaterialPageRoute(
                                          //             builder: (context) =>
                                          //                 HomePage(
                                          //                   userType:
                                          //                       registerViewModel
                                          //                           .authDetailResponse!
                                          //                           .role,
                                          //                   loginBoth:
                                          //                       registerViewModel
                                          //                           .authDetailResponse!
                                          //                           .role,
                                          //                 )),
                                          //       );
                                          //       ToastNotification.showSuccessToast(
                                          //           context,
                                          //           "Registered Successfully");
                                          //     } else {
                                          //       ToastNotification.showErrorToast(
                                          //           context,
                                          //           "Register user failed");
                                          //     }
                                          //   } catch (e) {
                                          //     if (kDebugMode) {
                                          //       print('Sign-Up Error: $e');
                                          //     }
                                          //   }
                                          // }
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
