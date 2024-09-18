class AuthUser {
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
  final String verificationCode;
  final String bio;
  final String paypal;
  final String profilePictureURL;
  final String dateOfBirth;
  final String role;
  final String provider;

  AuthUser({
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
    required this.verificationCode,
    required this.bio,
    required this.paypal,
    required this.profilePictureURL,
    required this.dateOfBirth,
    required this.role,
    required this.provider,
  });

  factory AuthUser.fromJson(Map<String, dynamic> json) {
    return AuthUser(
      id: json['id'] ?? 0,
      keyCloakID: json['KeyCloakID'] ?? '',
      username: json['Username'] ?? '',
      firstName: json['FirstName'] ?? '',
      lastName: json['LastName'] ?? '',
      address: json['Address'] ?? '',
      email: json['Email'] ?? '',
      phone: json['Phone'] ?? '',
      whatsapp: json['Whatsapp'] ?? '',
      country: json['Country'] ?? '',
      city: json['City'] ?? '',
      verificationCode: json['VerificationCode'] ?? '',
      bio: json['Bio'] ?? '',
      paypal: json['Paypal'] ?? '',
      profilePictureURL: json['ProfilePictureURL'] ?? '',
      dateOfBirth: json['DateOfBirth'] ?? '',
      role: json['Role'] ?? '',
      provider: json['Provider'] ?? '',
    );
  }
}
