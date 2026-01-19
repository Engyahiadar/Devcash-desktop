import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class TokenStorage {
  // Create a singleton secure storage instance
  static const _storage = FlutterSecureStorage();

  static const _tokenKey = "auth_token";

  /// Save token securely
  static Future<void> saveToken(String token) async {
    await _storage.write(key: _tokenKey, value: token);
  }

  /// Retrieve token if it exists
  static Future<String?> getToken() async {
    return await _storage.read(key: _tokenKey);
  }

  /// Clear stored token
  static Future<void> clearToken() async {
    await _storage.delete(key: _tokenKey);
  }
}
