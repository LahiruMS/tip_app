class UserModel {
  final String userId;
  final String email;

  UserModel({required this.userId, required this.email});

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      userId: json['userid'],
      email: json['email'],
    );
  }
}

class AuthResponse {
  final UserModel user;
  final String message;
  final String accessToken;

  AuthResponse({
    required this.user,
    required this.message,
    required this.accessToken,
  });

  factory AuthResponse.fromJson(Map<String, dynamic> json) {
    return AuthResponse(
      user: UserModel.fromJson(json['data']),
      message: json['message'],
      accessToken: json['access_token'],
    );
  }
}
