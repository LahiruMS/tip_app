class RatingSummary {
  final String overallRating;
  final int totalRatings;
  final List<RatingDistribution> ratingsDistribution;

  RatingSummary({
    required this.overallRating,
    required this.totalRatings,
    required this.ratingsDistribution,
  });

  factory RatingSummary.fromJson(Map<String, dynamic> json) {
    return RatingSummary(
      overallRating: json['overallRating'] as String,
      totalRatings: json['totalRatings'] as int,
      ratingsDistribution: (json['ratingsDistribution'] as List)
          .map((item) => RatingDistribution.fromJson(item))
          .toList()
          ..sort((a, b) => b.rating.compareTo(a.rating)),
    );
  }

  toStringAsFixed(int i) {}
}

class RatingDistribution {
  final int rating;
  final String percentage;

  RatingDistribution({
    required this.rating,
    required this.percentage,
  });

  factory RatingDistribution.fromJson(Map<String, dynamic> json) {
    return RatingDistribution(
      rating: json['rating'] as int,
      percentage: json['percentage'] as String,
    );
  }
}
