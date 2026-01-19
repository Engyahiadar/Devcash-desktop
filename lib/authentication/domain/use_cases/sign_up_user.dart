import '../../models/auth/user_model.dart';
import '../../presentation/auth_repository.dart';

class SignUpUser {
  final AuthRepository _repository;

  SignUpUser(this._repository);

  Future<UserModel> execute({
    required String name,
    required String email,
    required String password,
    required String confirmPassword,
  }) async {
    final response = await _repository.signUp(
      name: name,
      email: email,
      password: password,
      confirmPassword: confirmPassword,
    );

    // Assuming your repository returns token + user data
    if (!response.containsKey("token") || !response.containsKey("user")) {
      throw Exception("Invalid signup response from server");
    }

    // Parse user model
    return UserModel.fromJson(response["user"]);
  }
}