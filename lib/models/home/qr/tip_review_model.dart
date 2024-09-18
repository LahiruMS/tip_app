import 'dart:convert';

class TipModel {
  final String tipperID;
  final String serviceProviderID;
  final double amount;
  final DateTime tipDate;
  final String review;
  final int rating;
  final String? comment;
  final int tipId;
  final bool isHidden;
  final DateTime createdAt;
  final DateTime updatedAt;

  TipModel({
    required this.tipperID,
    required this.serviceProviderID,
    required this.amount,
    required this.tipDate,
    required this.review,
    required this.rating,
    this.comment,
    required this.tipId,
    required this.isHidden,
    required this.createdAt,
    required this.updatedAt,
  });

  factory TipModel.fromJson(Map<String, dynamic> json) {
    return TipModel(
      tipperID: json['TipperID'] as String,
      serviceProviderID: json['ServiceProviderID'] as String,
      amount: (json['Amount'] as num).toDouble(),
      tipDate: DateTime.parse(json['TipDate'] as String),
      review: json['Review'] as String,
      rating: json['Rating'] as int,
      comment: json['Comment'] as String?,
      tipId: json['TipId'] as int,
      isHidden: json['IsHidden'] as bool,
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: DateTime.parse(json['updatedAt'] as String),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'TipperID': tipperID,
      'ServiceProviderID': serviceProviderID,
      'Amount': amount,
      'TipDate': tipDate.toIso8601String(),
      'Review': review,
      'Rating': rating,
      'Comment': comment,
      'TipId': tipId,
      'IsHidden': isHidden,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
    };
  }
}
