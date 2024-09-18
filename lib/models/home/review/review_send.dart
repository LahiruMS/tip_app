import 'dart:convert';

class Tip {
  final int tipId;
  final String tipperId;
  final String serviceProviderId;
  final String amount;
  final String tipDate;
  final String? review;
  final int rating;
  final String? comment;
  final bool isHidden;
  final DateTime createdAt;
  final DateTime updatedAt;
  final Tipper tipper;
  final ServiceProvider serviceProvider;

  Tip({
    required this.tipId,
    required this.tipperId,
    required this.serviceProviderId,
    required this.amount,
    required this.tipDate,
    this.review,
    required this.rating,
    this.comment,
    required this.isHidden,
    required this.createdAt,
    required this.updatedAt,
    required this.tipper,
    required this.serviceProvider,
  });

  factory Tip.fromJson(Map<String, dynamic> json) {
    return Tip(
      tipId: json['TipId'],
      tipperId: json['TipperID'],
      serviceProviderId: json['ServiceProviderID'],
      amount: json['Amount'],
      tipDate: json['TipDate'],
      review: json['Review'],
      rating: json['Rating'],
      comment: json['Comment'],
      isHidden: json['IsHidden'],
      createdAt: DateTime.parse(json['createdAt']),
      updatedAt: DateTime.parse(json['updatedAt']),
      tipper: Tipper.fromJson(json['tipper']),
      serviceProvider: ServiceProvider.fromJson(json['serviceProvider']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'TipId': tipId,
      'TipperID': tipperId,
      'ServiceProviderID': serviceProviderId,
      'Amount': amount,
      'TipDate': tipDate,
      'Review': review,
      'Rating': rating,
      'Comment': comment,
      'IsHidden': isHidden,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
      'tipper': tipper.toJson(),
      'serviceProvider': serviceProvider.toJson(),
    };
  }
}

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
  final String bio;
  final String paypal;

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
    required this.bio,
    required this.paypal,
  });

  factory Tipper.fromJson(Map<String, dynamic> json) {
    return Tipper(
      id: json['id'],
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
      paypal: json['Paypal'],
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
      'Bio': bio,
      'Paypal': paypal,
    };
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
  final String bio;
  final String paypal;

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
    required this.bio,
    required this.paypal,
  });

  factory ServiceProvider.fromJson(Map<String, dynamic> json) {
    return ServiceProvider(
      id: json['id'],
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
      paypal: json['Paypal'],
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
      'Bio': bio,
      'Paypal': paypal,
    };
  }
}
