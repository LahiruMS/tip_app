class TipsResponse {
  final Data? data;
  final String message;

  TipsResponse({required this.data, required this.message});

  factory TipsResponse.fromJson(Map<String, dynamic> json) {
    return TipsResponse(
      data: json['data'] != null && json['data'] is Map<String, dynamic>
          ? Data.fromJson(json['data'])
          : null,
      message: json['message'] ?? '',
    );
  }
}

class Data {
  final List<TipItem> items;
  final Meta meta;

  Data({required this.items, required this.meta});

  factory Data.fromJson(Map<String, dynamic> json) {
    return Data(
      items: json['items'] is List
          ? (json['items'] as List)
              .map((item) =>
                  item is Map<String, dynamic> ? TipItem.fromJson(item) : null)
              .where((item) => item != null)
              .cast<TipItem>()
              .toList()
          : [],
      meta: json['meta'] != null && json['meta'] is Map<String, dynamic>
          ? Meta.fromJson(json['meta'])
          : Meta.empty(), // Default value in case of error
    );
  }
}

class TipItem {
  final int tipId;
  final String tipperId;
  final String serviceProviderId;
  final String amount;
  final DateTime tipDate; // Non-nullable DateTime
  final String review;
  final int rating;
  final String? comment;
  final DateTime createdAt; // Non-nullable DateTime
  final DateTime updatedAt; // Non-nullable DateTime
  final User tipper;
  final User serviceProvider;

  TipItem({
    required this.tipId,
    required this.tipperId,
    required this.serviceProviderId,
    required this.amount,
    required this.tipDate, // Non-nullable
    required this.review,
    required this.rating,
    this.comment,
    required this.createdAt, // Non-nullable
    required this.updatedAt, // Non-nullable
    required this.tipper,
    required this.serviceProvider,
  });

  factory TipItem.fromJson(Map<String, dynamic> json) {
    return TipItem(
      tipId: json['TipId'] ?? 0,
      tipperId: json['TipperID'] ?? '',
      serviceProviderId: json['ServiceProviderID'] ?? '',
      amount: json['Amount'] ?? '',
      tipDate: json['TipDate'] != null
          ? DateTime.tryParse(json['TipDate']) ??
              DateTime.now() // Ensure a valid DateTime
          : DateTime.now(), // Provide default value if null
      review: json['Review'] ?? '',
      rating: json['Rating'] ?? 0,
      comment: json['Comment'],
      createdAt: json['createdAt'] != null
          ? DateTime.tryParse(json['createdAt']) ??
              DateTime.now() // Ensure a valid DateTime
          : DateTime.now(), // Provide default value if null
      updatedAt: json['updatedAt'] != null
          ? DateTime.tryParse(json['updatedAt']) ??
              DateTime.now() // Ensure a valid DateTime
          : DateTime.now(), // Provide default value if null
      tipper: json['tipper'] is Map<String, dynamic>
          ? User.fromJson(json['tipper'])
          : User.empty(),
      serviceProvider: json['serviceProvider'] is Map<String, dynamic>
          ? User.fromJson(json['serviceProvider'])
          : User.empty(),
    );
  }
}

class Meta {
  final int totalItems;
  final int itemCount;
  final int itemsPerPage;
  final int totalPages;
  final int currentPage;

  Meta({
    required this.totalItems,
    required this.itemCount,
    required this.itemsPerPage,
    required this.totalPages,
    required this.currentPage,
  });

  factory Meta.fromJson(Map<String, dynamic> json) {
    return Meta(
      totalItems: json['totalItems'] ?? 0,
      itemCount: json['itemCount'] ?? 0,
      itemsPerPage: json['itemsPerPage'] ?? 0,
      totalPages: json['totalPages'] ?? 0,
      currentPage: json['currentPage'] ?? 0,
    );
  }

  // A factory constructor to return a default Meta object in case of errors
  factory Meta.empty() {
    return Meta(
      totalItems: 0,
      itemCount: 0,
      itemsPerPage: 0,
      totalPages: 0,
      currentPage: 0,
    );
  }
}

class User {
  final int id;
  final String keyCloakId;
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
  final String bio;
  final String paypal;
  final String profilePictureUrl;
  final String dateOfBirth;
  final String role;
  final String? notificationSettings;
  final BankDetails? bankDetails;
  final String provider;
  final DateTime createdAt; // Non-nullable DateTime
  final DateTime updatedAt; // Non-nullable DateTime

  User({
    required this.id,
    required this.keyCloakId,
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
    required this.bio,
    required this.paypal,
    required this.profilePictureUrl,
    required this.dateOfBirth,
    required this.role,
    this.notificationSettings,
    this.bankDetails,
    required this.provider,
    required this.createdAt, // Non-nullable
    required this.updatedAt, // Non-nullable
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'] ?? 0,
      keyCloakId: json['KeyCloakID'] ?? '',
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
      bio: json['Bio'] ?? '',
      paypal: json['Paypal'] ?? '',
      profilePictureUrl: json['ProfilePictureURL'] ?? '',
      dateOfBirth: json['DateOfBirth'] ?? '',
      role: json['Role'] ?? '',
      notificationSettings: json['NotificationSettings'],
      bankDetails: json['BankDetails'] != null &&
              json['BankDetails'] is Map<String, dynamic>
          ? BankDetails.fromJson(json['BankDetails'])
          : null,
      provider: json['Provider'] ?? '',
      createdAt: json['CreatedAt'] != null
          ? DateTime.tryParse(json['CreatedAt']) ??
              DateTime.now() // Ensure a valid DateTime
          : DateTime.now(), // Provide default value if null
      updatedAt: json['UpdatedAt'] != null
          ? DateTime.tryParse(json['UpdatedAt']) ??
              DateTime.now() // Ensure a valid DateTime
          : DateTime.now(), // Provide default value if null
    );
  }

  // A factory constructor to return a default User object in case of errors
  factory User.empty() {
    return User(
      id: 0,
      keyCloakId: '',
      username: '',
      firstName: '',
      lastName: '',
      address: '',
      email: '',
      phone: '',
      country: '',
      city: '',
      bio: '',
      paypal: '',
      profilePictureUrl: '',
      dateOfBirth: '',
      role: '',
      provider: '',
      createdAt: DateTime.now(), // Default value
      updatedAt: DateTime.now(), // Default value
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
