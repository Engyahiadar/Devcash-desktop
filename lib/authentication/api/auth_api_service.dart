// lib/authentication/api/auth_api_service.dart
import '../../services/api_client.dart';

class AuthApiService {
  final ApiClient _client;

  AuthApiService(this._client);

  Future<Map<String, dynamic>> signUp({
    required String name,
    required String email,
    required String password,
    required String confirmPassword,
  }) async {
    return await _client.post(
      "register",
      body: {
        "name": name,
        "email": email,
        "password": password,
        "password_confirmation": confirmPassword,
      },
    );
  }

  Future<Map<String, dynamic>> login({
    required String email,
    required String password,
  }) async {
    return await _client.post(
      "login",
      body: {
        "email": email,
        "password": password,
      },
    );
  }
}
