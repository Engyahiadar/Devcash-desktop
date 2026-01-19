// lib/authentication/presentation/auth_repository.dart
abstract class AuthRepository {
  Future<Map<String, dynamic>> signUp({
    required String name,
    required String email,
    required String password,
    required String confirmPassword,
  });

  Future<Map<String, dynamic>> login({
    required String email,
    required String password,
  });
}
