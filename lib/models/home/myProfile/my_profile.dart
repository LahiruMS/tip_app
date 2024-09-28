class BankDetails {
  final String accountNumber;
  final String bankName;
  final String routingNumber;

  BankDetails({
    required this.accountNumber,
    required this.bankName,
    required this.routingNumber,
  });

  factory BankDetails.fromJson(Map<String, dynamic> json) {
    return BankDetails(
      accountNumber: json['accountNumber'] as String? ?? '',
      bankName: json['bankName'] as String? ?? '',
      routingNumber: json['ibanNumber'] as String? ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'accountNumber': accountNumber,
      'bankName': bankName,
      'ibanNumber': routingNumber,
    };
  }
}

class User {
  final int id;
  final String keyCloakID;
  final String username;
  final String firstName;
  final String lastName;
  final String address;
  final String email;
  final String phone;
  final String whatsapp;
  final String country;
  final String city;
  final String? verificationCode;
  final String bio;
  final String paypal;
  final String profilePictureURL;
  final String dateOfBirth;
  final String role;
  final String? notificationSettings;
  final BankDetails? bankDetails;
  final String provider;
  final DateTime createdAt;
  final DateTime updatedAt;
  final String totalTipsGiven;
  final String? accountNumber;
  final String? ibanNumber;
  final String? bankName;

  User({
    required this.id,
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
    this.verificationCode,
    required this.bio,
    required this.paypal,
    required this.profilePictureURL,
    required this.dateOfBirth,
    required this.role,
    this.notificationSettings,
    this.bankDetails,
    required this.provider,
    required this.createdAt,
    required this.updatedAt,
    required this.totalTipsGiven,
    this.accountNumber,
    this.ibanNumber,
    this.bankName,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'] as int? ?? 0,
      keyCloakID: json['KeyCloakID'] as String? ?? '',
      username: json['Username'] as String? ?? '',
      firstName: json['FirstName'] as String? ?? '',
      lastName: json['LastName'] as String? ?? '',
      address: json['Address'] as String? ?? '',
      email: json['Email'] as String? ?? '',
      phone: json['Phone'] as String? ?? '',
      whatsapp: json['Whatsapp'] as String? ?? '',
      country: json['Country'] as String? ?? '',
      city: json['City'] as String? ?? '',
      verificationCode: json['VerificationCode'] as String?,
      bio: json['Bio'] as String? ?? '',
      paypal: json['Paypal'] as String? ?? '',
      profilePictureURL: json['ProfilePictureURL'] as String? ?? '',
      dateOfBirth: json['DateOfBirth'] as String? ?? '',
      role: json['Role'] as String? ?? '',
      notificationSettings: json['NotificationSettings'] as String?,
     bankDetails: json['bankDetails'] != null &&
              json['bankDetails'] is List &&
              json['bankDetails'].isNotEmpty &&
              json['bankDetails'][0] is Map<String, dynamic>
          ? BankDetails.fromJson(json['bankDetails'][0] as Map<String, dynamic>)
          : null,
      provider: json['Provider'] as String? ?? '',
      createdAt: DateTime.tryParse(json['CreatedAt'] as String? ?? '') ??
          DateTime.now(),
      updatedAt: DateTime.tryParse(json['UpdatedAt'] as String? ?? '') ??
          DateTime.now(),
      totalTipsGiven: json['TotalTipsGiven'] as String? ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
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
      'VerificationCode': verificationCode,
      'Bio': bio,
      'Paypal': paypal,
      'ProfilePictureURL': profilePictureURL,
      'DateOfBirth': dateOfBirth,
      'Role': role,
      'NotificationSettings': notificationSettings,
      // 'BankDetails': bankDetails?.toJson(),
      'Provider': provider,
      'CreatedAt': createdAt.toIso8601String(),
      'UpdatedAt': updatedAt.toIso8601String(),
      'TotalTipsGiven': totalTipsGiven,
      'accountNumber': bankDetails!.accountNumber,
      'bankName': bankDetails!.bankName,
      'ibanNumber': bankDetails!.routingNumber,
    };
  }
}
