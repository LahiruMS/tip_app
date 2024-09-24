class UserDetails {
  final int id;
  final String? keyCloakID;
  final String? username;
  final String? firstName;
  final String? lastName;
  final String? address;
  final String? email;
  final String? phone;
  final String? whatsapp;
  final String? country;
  final String? city;
  final String? bio;
  final String? paypal;
  final String? profilePictureURL;
  final String? dateOfBirth;
  final String? role;
  final String? stripeCustomerId;
  final String? status;
  final double totalTips;
  final double totalWithdrawal;
  final double totalTipsGiven;
  final double balance;

  UserDetails({
    required this.id,
    this.keyCloakID,
    this.username,
    this.firstName,
    this.lastName,
    this.address,
    this.email,
    this.phone,
    this.whatsapp,
    this.country,
    this.city,
    this.bio,
    this.paypal,
    this.profilePictureURL,
    this.dateOfBirth,
    this.role,
    this.stripeCustomerId,
    this.status,
    required this.totalTips,
    required this.totalWithdrawal,
    required this.totalTipsGiven,
    required this.balance,
  });

  factory UserDetails.fromJson(Map<String, dynamic> json) {
    return UserDetails(
      id: json['id'] ?? 0,
      keyCloakID: json['KeyCloakID'] as String?,
      username: json['Username'] as String?,
      firstName: json['FirstName'] as String?,
      lastName: json['LastName'] as String?,
      address: json['Address'] as String?,
      email: json['Email'] as String?,
      phone: json['Phone'] as String?,
      whatsapp: json['Whatsapp'] as String?,
      country: json['Country'] as String?,
      city: json['City'] as String?,
      bio: json['Bio'] as String?,
      paypal: json['Paypal'] as String?,
      profilePictureURL: json['ProfilePictureURL'] as String?,
      dateOfBirth: json['DateOfBirth'] as String?,
      role: json['Role'] as String?,
      stripeCustomerId: json['stripeCustomerId'] as String?,
      status: json['Status'] as String?,
      totalTips: double.tryParse(json['TotalTips']?.toString() ?? '0.0') ?? 0.0,
      totalWithdrawal:
          double.tryParse(json['TotalWithdrawal']?.toString() ?? '0.0') ?? 0.0,
      totalTipsGiven:
          double.tryParse(json['TotalTipsGiven']?.toString() ?? '0.0') ?? 0.0,
      balance: double.tryParse(json['balance']?.toString() ?? '0.0') ?? 0.0,
    );
  }
}
