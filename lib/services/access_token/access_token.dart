import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class TokenStorage {
  final _storage = const FlutterSecureStorage();

  Future<void> saveToken(String token) async {
    await _storage.write(key: 'access_token', value: token);
  }

  Future<String?> getToken() async {
    return await _storage.read(key: 'access_token');
  }

  Future<void> deleteToken() async {
    await _storage.delete(key: 'access_token');
  }

  Future<void> saveUserRole(String role) async {
    await _storage.write(key: 'user_role', value: role);
  }

  Future<String?> getUserRole() async {
    return await _storage.read(key: 'user_role');
  }

  Future<void> deleteUserRole() async {
    await _storage.delete(key: 'user_role');
  }

  Future<void> saveKeyCloakID(String keyCloakID) async {
    await _storage.write(key: 'keycloak_id', value: keyCloakID);
  }

  Future<String?> getKeyCloakID() async {
    return await _storage.read(key: 'keycloak_id');
  }

  Future<void> deleteKeyCloakID() async {
    await _storage.delete(key: 'keycloak_id');
  }

  // Method to save role_tag
  Future<void> saveRoleTag(String roleTag) async {
    await _storage.write(key: 'role_tag', value: roleTag);
  }

  // Method to retrieve role_tag
  Future<String?> getRoleTag() async {
    return await _storage.read(key: 'role_tag');
  }

  // Method to delete role_tag
  Future<void> deleteRoleTag() async {
    await _storage.delete(key: 'role_tag');
  }
}
