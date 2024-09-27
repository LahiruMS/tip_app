class ErrorBalanceResponse {
  final String message;

  ErrorBalanceResponse({
    required this.message,
  });

  factory ErrorBalanceResponse.fromJson(Map<String, dynamic> json) {
    return ErrorBalanceResponse(
      message: json['message'],
    );
  }
}
