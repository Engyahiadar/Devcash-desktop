// lib/authentication/domain/use_cases/login_user.dart
import '../../models/auth/user_model.dart';
import '../../presentation/auth_repository.dart';

class LoginUser {
  final AuthRepository _repository;

  LoginUser(this._repository);

  Future<UserModel> execute({
    required String email,
    required String password,
  }) async {
    final response = await _repository.login(
      email: email,
      password: password,
    );

    if (!response.containsKey("token") || !response.containsKey("user")) {
      throw Exception("Invalid login response from server");
    }

    return UserModel.fromJson(response["user"]);
  }
}
