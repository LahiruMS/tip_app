class LoginResponse {
  final Data data;
  final String message;

  LoginResponse({required this.data, required this.message});

  factory LoginResponse.fromJson(Map<String, dynamic> json) {
    return LoginResponse(
      data: Data.fromJson(json['data']),
      message: json['message'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'data': data.toJson(),
      'message': message,
    };
  }
}

class Data {
  final String userId;
  final String role;
  final String idToken;
  final String email;

  Data({
    required this.userId,
    required this.role,
    required this.idToken,
    required this.email,
  });

  factory Data.fromJson(Map<String, dynamic> json) {
    return Data(
      userId: json['userid'],
      role: json['role'],
      idToken: json['id_token'],
      email: json['email'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'userid': userId,
      'role': role,
      'id_token': idToken,
      'email': email,
    };
  }
}
