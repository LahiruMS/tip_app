// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'rating_summary.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RatingSummary _$RatingSummaryFromJson(Map<String, dynamic> json) => RatingSummary(
      overallRating: json['overallRating'] as String,
      totalRatings: json['totalRatings'] as int,
      ratingDistributions: (json['ratingsDistribution'] as List).map((e) => RatingDistribution.fromJson(e as Map<String, dynamic>)).toList()
        ..sort((a, b) => b.rating.compareTo(a.rating)),
    );

Map<String, dynamic> _$RatingSummaryToJson(RatingSummary instance) => <String, dynamic>{
      'overallRating': instance.overallRating,
      'totalRatings': instance.totalRatings,
      'ratingsDistribution': instance.ratingDistributions.map((e) => e.toJson()).toList(),
    };
