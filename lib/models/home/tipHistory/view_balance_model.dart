class BalanceResponse {
  final double balance;
  final String message;

  BalanceResponse({
    required this.balance,
    required this.message,
  });

  factory BalanceResponse.fromJson(Map<String, dynamic> json) {
    return BalanceResponse(
      balance:
          (json['data']['balance'] as num).toDouble(), // Safely cast to double
      message: json['message'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'data': {
        'balance': balance,
      },
      'message': message,
    };
  }
}
