class DetailUser {
  String keyCloakID;
  String username;
  String firstName;
  String lastName;
  String address;
  String email;
  String phone;
  String whatsapp;
  String country;
  String city;
  String bio;
  String profilePictureURL;
  String dateOfBirth;
  String role;
  String? verificationCode;
  String? paypal;
  String? notificationSettings;
  String? bankDetails;
  String provider;
  int id;
  String createdAt;
  String updatedAt;

  DetailUser({
    required this.keyCloakID,
    required this.username,
    required this.firstName,
    required this.lastName,
    required this.address,
    required this.email,
    required this.phone,
    required this.whatsapp,
    required this.country,
    required this.city,
    required this.bio,
    required this.profilePictureURL,
    required this.dateOfBirth,
    required this.role,
    this.verificationCode,
    this.paypal,
    this.notificationSettings,
    this.bankDetails,
    required this.provider,
    required this.id,
    required this.createdAt,
    required this.updatedAt,
  });

  // Factory method to create a DetailUser object from JSON
  factory DetailUser.fromJson(Map<String, dynamic> json) {
    return DetailUser(
      keyCloakID: json['KeyCloakID'],
      username: json['Username'],
      firstName: json['FirstName'],
      lastName: json['LastName'],
      address: json['Address'],
      email: json['Email'],
      phone: json['Phone'],
      whatsapp: json['Whatsapp'],
      country: json['Country'],
      city: json['City'],
      bio: json['Bio'],
      profilePictureURL: json['ProfilePictureURL'],
      dateOfBirth: json['DateOfBirth'],
      role: json['Role'],
      verificationCode: json['VerificationCode'],
      paypal: json['Paypal'],
      notificationSettings: json['NotificationSettings'],
      bankDetails: json['BankDetails'],
      provider: json['Provider'],
      id: json['id'],
      createdAt: json['CreatedAt'],
      updatedAt: json['UpdatedAt'],
    );
  }

  // Method to convert DetailUser object to JSON
  Map<String, dynamic> toJson() {
    return {
      'KeyCloakID': keyCloakID,
      'Username': username,
      'FirstName': firstName,
      'LastName': lastName,
      'Address': address,
      'Email': email,
      'Phone': phone,
      'Whatsapp': whatsapp,
      'Country': country,
      'City': city,
      'Bio': bio,
      'ProfilePictureURL': profilePictureURL,
      'DateOfBirth': dateOfBirth,
      'Role': role,
      'VerificationCode': verificationCode,
      'Paypal': paypal,
      'NotificationSettings': notificationSettings,
      'BankDetails': bankDetails,
      'Provider': provider,
      'id': id,
      'CreatedAt': createdAt,
      'UpdatedAt': updatedAt,
    };
  }
}
