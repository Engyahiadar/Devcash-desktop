import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import '../../services/token_storage.dart';
import 'models/auth/user_model.dart';

class AuthViewModel extends ChangeNotifier {
  static final AuthViewModel instance = AuthViewModel._internal();
  AuthViewModel._internal();

  String? _token;
  UserModel? _user;

  String? get token => _token;
  UserModel? get user => _user;
  bool get isLoggedIn => _token != null && _user != null;

  Future<void> setAuth({required String token, required UserModel user}) async {
    _token = token;
    _user = user;
    await TokenStorage.saveToken(token);
    notifyListeners();
  }

  Future<void> loadAuth() async {
    _token = await TokenStorage.getToken();
    notifyListeners();
  }

  Future<void> signOut() async {
    _token = null;
    _user = null;
    await TokenStorage.clearToken();
    notifyListeners();
  }

  Future<void> logout() async {
    if (_token == null) return;

    final url = Uri.parse("http://localhost:8000/api/logout");
    try {
      final response = await http.post(
        url,
        headers: {
          "Authorization": "Bearer $_token",
          "Accept": "application/json",
        },
      );

      if (response.statusCode == 200) {
        await signOut();
      } else {
        await signOut();
      }
    } catch (e) {
      await signOut();
    }
  }
}
