// lib/authentication/data/auth_repository_impl.dart
import '../../services/token_storage.dart';
import '../api/auth_api_service.dart';
import '../presentation/auth_repository.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthApiService _apiService;

  AuthRepositoryImpl(this._apiService);

  @override
  Future<Map<String, dynamic>> signUp({
    required String name,
    required String email,
    required String password,
    required String confirmPassword,
  }) async {
    final response = await _apiService.signUp(
      name: name,
      email: email,
      password: password,
      confirmPassword: confirmPassword,
    );
    if (response.containsKey("token")) {
      await TokenStorage.saveToken(response["token"]);
    }
    return response;
  }

  @override
  Future<Map<String, dynamic>> login({
    required String email,
    required String password,
  }) async {
    final response = await _apiService.login(
      email: email,
      password: password,
    );
    if (response.containsKey("token")) {
      await TokenStorage.saveToken(response["token"]);
    }
    return response;
  }
}
