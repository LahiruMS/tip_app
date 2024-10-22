import 'package:tipapp/services/core/api.service.dart';
import 'package:tipapp/services/user/model/user.dart';

export "model/user.dart";

class UserService {
  static Future<User?> getUserByID(String id) async {
    final response = await http.get("/user-details/keycloak/$id");
    return response != null ? User.fromJson(response["data"]) : null;
  }

  static Future<User?> updateCurrentUserProfile(User user) async {
    final response = await http.patch("/user-details", payload: {
      "FirstName": user.firstName,
      "LastName": user.lastName,
      "Address": user.address,
      "Country": user.country,
      "City": user.city,
      "Bio": user.bio,
      "DateOfBirth": user.dateOfBirth,
      "Phone": user.phone,
      "Whatsapp": user.whatsapp,
      "ProfilePictureURL": user.profilePictureURL,
      "accountNumber": user.bankDetails?.accountNumber,
      "bankName": user.bankDetails?.bankName,
      "ibanNumber": user.bankDetails?.ibanNumber,
      "Paypal": user.paypal,
    });
    return response != null ? User.fromJson(response["data"]) : null;
  }

  static Future<User?> updateCurrentUserRole(UserRole role) async {
    final response = await http.patch("/user-details", payload: {"Role": role.toString()});
    return response != null ? User.fromJson(response["data"]) : null;
  }
}
