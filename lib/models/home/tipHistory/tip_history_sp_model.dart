// models.dart

class Tipper {
  final int id;
  final String keyCloakID;
  final String username;
  final String firstName;
  final String lastName;
  final String address;
  final String email;
  final String phone;
  final String? whatsapp;
  final String country;
  final String city;
  final String? verificationCode;
  final String? bio;
  final String paypal;
  final String profilePictureURL;
  final String dateOfBirth;
  final String role;
  final String? bankDetails;
  final String provider;
  final DateTime createdAt;
  final DateTime updatedAt;

  Tipper({
    required this.id,
    required this.keyCloakID,
    required this.username,
    required this.firstName,
    required this.lastName,
    required this.address,
    required this.email,
    required this.phone,
    this.whatsapp,
    required this.country,
    required this.city,
    this.verificationCode,
    this.bio,
    required this.paypal,
    required this.profilePictureURL,
    required this.dateOfBirth,
    required this.role,
    this.bankDetails,
    required this.provider,
    required this.createdAt,
    required this.updatedAt,
  });

  factory Tipper.fromJson(Map<String, dynamic> json) {
    return Tipper(
      id: json['id'] ?? 0,
      keyCloakID: json['KeyCloakID'] ?? '',
      username: json['Username'] ?? '',
      firstName: json['FirstName'] ?? '',
      lastName: json['LastName'] ?? '',
      address: json['Address'] ?? '',
      email: json['Email'] ?? '',
      phone: json['Phone'] ?? '',
      whatsapp: json['Whatsapp'],
      country: json['Country'] ?? '',
      city: json['City'] ?? '',
      verificationCode: json['VerificationCode'],
      bio: json['Bio'],
      paypal: json['Paypal'] ?? '',
      profilePictureURL: json['ProfilePictureURL'] ?? '',
      dateOfBirth: json['DateOfBirth'] ?? '',
      role: json['Role'] ?? '',
      bankDetails: json['BankDetails'],
      provider: json['Provider'] ?? '',
      createdAt: json['CreatedAt'] != null
          ? DateTime.parse(json['CreatedAt'])
          : DateTime.now(),
      updatedAt: json['UpdatedAt'] != null
          ? DateTime.parse(json['UpdatedAt'])
          : DateTime.now(),
    );
  }

  // Empty instance with default values
  factory Tipper.empty() {
    return Tipper(
      id: 0,
      keyCloakID: '',
      username: '',
      firstName: '',
      lastName: '',
      address: '',
      email: '',
      phone: '',
      whatsapp: null,
      country: '',
      city: '',
      verificationCode: null,
      bio: null,
      paypal: '',
      profilePictureURL: '',
      dateOfBirth: '',
      role: '',
      bankDetails: null,
      provider: '',
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    );
  }
}

class ServiceProvider {
  final int id;
  final String keyCloakID;
  final String username;
  final String firstName;
  final String lastName;
  final String address;
  final String email;
  final String phone;
  final String? whatsapp;
  final String country;
  final String city;
  final String? verificationCode;
  final String? bio;
  final String paypal;
  final String profilePictureURL;
  final String dateOfBirth;
  final String role;
  final BankDetails? bankDetails;
  final String provider;
  final DateTime createdAt;
  final DateTime updatedAt;

  ServiceProvider({
    required this.id,
    required this.keyCloakID,
    required this.username,
    required this.firstName,
    required this.lastName,
    required this.address,
    required this.email,
    required this.phone,
    this.whatsapp,
    required this.country,
    required this.city,
    this.verificationCode,
    this.bio,
    required this.paypal,
    required this.profilePictureURL,
    required this.dateOfBirth,
    required this.role,
    this.bankDetails,
    required this.provider,
    required this.createdAt,
    required this.updatedAt,
  });

  factory ServiceProvider.fromJson(Map<String, dynamic> json) {
    return ServiceProvider(
      id: json['id'] ?? 0,
      keyCloakID: json['KeyCloakID'] ?? '',
      username: json['Username'] ?? '',
      firstName: json['FirstName'] ?? '',
      lastName: json['LastName'] ?? '',
      address: json['Address'] ?? '',
      email: json['Email'] ?? '',
      phone: json['Phone'] ?? '',
      whatsapp: json['Whatsapp'],
      country: json['Country'] ?? '',
      city: json['City'] ?? '',
      verificationCode: json['VerificationCode'],
      bio: json['Bio'],
      paypal: json['Paypal'] ?? '',
      profilePictureURL: json['ProfilePictureURL'] ?? '',
      dateOfBirth: json['DateOfBirth'] ?? '',
      role: json['Role'] ?? '',
      bankDetails: json['BankDetails'] != null &&
              json['BankDetails'] is Map<String, dynamic>
          ? BankDetails.fromJson(json['BankDetails'])
          : null,
      provider: json['Provider'] ?? '',
      createdAt: json['CreatedAt'] != null
          ? DateTime.parse(json['CreatedAt'])
          : DateTime.now(),
      updatedAt: json['UpdatedAt'] != null
          ? DateTime.parse(json['UpdatedAt'])
          : DateTime.now(),
    );
  }

  // Empty instance with default values
  factory ServiceProvider.empty() {
    return ServiceProvider(
      id: 0,
      keyCloakID: '',
      username: '',
      firstName: '',
      lastName: '',
      address: '',
      email: '',
      phone: '',
      whatsapp: null,
      country: '',
      city: '',
      verificationCode: null,
      bio: null,
      paypal: '',
      profilePictureURL: '',
      dateOfBirth: '',
      role: '',
      bankDetails: null,
      provider: '',
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    );
  }
}

class Tip {
  final int tipId;
  final String tipperID;
  final String serviceProviderID;
  final String amount;
  final DateTime tipDate;
  final String review;
  final int rating;
  final String? comment;
  final DateTime createdAt;
  final DateTime updatedAt;
  final Tipper tipper;
  final ServiceProvider serviceProvider;

  Tip({
    required this.tipId,
    required this.tipperID,
    required this.serviceProviderID,
    required this.amount,
    required this.tipDate,
    required this.review,
    required this.rating,
    this.comment,
    required this.createdAt,
    required this.updatedAt,
    required this.tipper,
    required this.serviceProvider,
  });

  factory Tip.fromJson(Map<String, dynamic> json) {
    return Tip(
      tipId: json['TipId'] ?? 0,
      tipperID: json['TipperID'] ?? '',
      serviceProviderID: json['ServiceProviderID'] ?? '',
      amount: json['Amount'] ?? '',
      tipDate: json['TipDate'] != null
          ? DateTime.parse(json['TipDate'])
          : DateTime.now(),
      review: json['Review'] ?? '',
      rating: json['Rating'] ?? 0,
      comment: json['Comment'],
      createdAt: json['createdAt'] != null
          ? DateTime.parse(json['createdAt'])
          : DateTime.now(),
      updatedAt: json['updatedAt'] != null
          ? DateTime.parse(json['updatedAt'])
          : DateTime.now(),
      tipper: json['tipper'] != null
          ? Tipper.fromJson(json['tipper'])
          : Tipper.empty(),
      serviceProvider: json['serviceProvider'] != null
          ? ServiceProvider.fromJson(json['serviceProvider'])
          : ServiceProvider.empty(),
    );
  }
}

class ResponseModel {
  final List<Tip> items;

  ResponseModel({required this.items});

  factory ResponseModel.fromJson(Map<String, dynamic> json) {
    // Extract the list of items from the nested 'data' field
    var data = json['data'] as Map<String, dynamic>?;
    if (data == null) {
      return ResponseModel(items: []);
    }

    var list = data['items'] as List? ?? [];
    List<Tip> tipList = list
        .whereType<Map<String, dynamic>>()
        .map((i) => Tip.fromJson(i))
        .toList();

    return ResponseModel(
      items: tipList,
    );
  }
}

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
      accountNumber: json['accountNumber'] ?? '',
      bankName: json['bankName'] ?? '',
      routingNumber: json['routingNumber'] ?? '',
    );
  }
}
